# frozen_string_literal: true

require_relative "../test_helper"
# Auth0::Algorithm is not loaded by require "auth0" (https://github.com/auth0/ruby-auth0/issues/844)
require_relative "../../lib/auth0/algorithm"
require "minitest/autorun"
require "webmock"
require "json"
require "jwt"
require "openssl"

class IdTokenValidatorTest < Minitest::Test
  include WebMock::API

  JWKS_URL = "https://samples.auth0.com/.well-known/jwks.json"
  ISSUER = "https://samples.auth0.com/"
  AUDIENCE = "test-client-id"

  def setup
    WebMock.enable!
    WebMock.disable_net_connect!
    Auth0::Algorithm::RS256.remove_jwks

    @rsa_private = OpenSSL::PKey::RSA.generate(2048)
    @rsa_jwk = JWT::JWK.new(@rsa_private, kid: "signing-key").export.merge(use: "sig", alg: "RS256")
  end

  def teardown
    Auth0::Algorithm::RS256.remove_jwks
    WebMock.reset!
    WebMock.allow_net_connect!
    WebMock.disable!
  end

  def test_sends_the_auth0_client_header_when_fetching_the_jwks
    stub_jwks([@rsa_jwk])
    expected = Object.new.extend(Auth0::Mixins::Headers).client_headers["Auth0-Client"]

    assert_valid(id_token("signing-key"))

    assert_requested(:get, JWKS_URL, headers: { "Auth0-Client" => expected }) do |request|
      request.headers.keys.none? { |name| %w[Content-Type Authorization].include?(name) }
    end
    sent = JSON.parse(Base64.urlsafe_decode64(expected))

    assert_equal "ruby-auth0", sent["name"]
    assert_equal Auth0::VERSION, sent["version"]
  end

  def test_does_not_make_the_telemetry_helpers_public
    public_methods = Auth0::Algorithm::RS256.public_instance_methods

    assert_empty public_methods & %i[telemetry telemetry_encoded client_headers]
  end

  def test_validates_a_token_when_the_jwks_has_a_key_of_an_unknown_type
    stub_jwks([unknown_type_jwk, @rsa_jwk])

    assert_valid(id_token("signing-key"))
  end

  def test_validates_a_token_when_the_jwks_has_an_okp_key
    stub_jwks([okp_jwk, @rsa_jwk])

    assert_valid(id_token("signing-key"))
  end

  def test_validates_a_token_when_the_jwks_has_an_ec_key
    stub_jwks([ec_jwk, @rsa_jwk])

    assert_valid(id_token("signing-key"))
  end

  def test_validates_a_token_when_the_jwks_has_an_akp_key
    stub_jwks([akp_jwk, @rsa_jwk])

    assert_valid(id_token("signing-key"))
  end

  def test_ignores_keys_that_are_not_rsa_keys_in_the_refetched_jwks
    old_key = JWT::JWK.new(OpenSSL::PKey::RSA.generate(2048), kid: "old-key").export
    stub_jwks([old_key])
    Auth0::Algorithm::RS256.jwks_url(JWKS_URL).jwks # warm the cache with the set from before the rotation
    stub_jwks([akp_jwk, @rsa_jwk])

    assert_valid(id_token("signing-key"))
  end

  def test_validates_a_token_when_another_rsa_key_in_the_jwks_is_malformed
    stub_jwks([malformed_rsa_jwk, @rsa_jwk])

    assert_valid(id_token("signing-key"))
  end

  def test_fails_when_the_rsa_key_of_the_token_is_malformed
    stub_jwks([malformed_rsa_jwk, @rsa_jwk])

    error = assert_raises(Auth0::InvalidIdToken) { validator.validate(id_token("malformed-key")) }

    assert_equal 'Could not find a public key for Key ID (kid) "malformed-key"', error.message
  end

  def test_does_not_refetch_the_jwks_for_a_token_that_names_a_key_that_is_not_an_rsa_key
    stub_jwks([akp_jwk, @rsa_jwk])
    Auth0::Algorithm::RS256.jwks_url(JWKS_URL).jwks # warm the cache

    3.times do
      assert_raises(Auth0::InvalidIdToken) { validator.validate(id_token("pq-key")) }
    end

    assert_requested(:get, JWKS_URL, times: 1)
  end

  def test_validates_a_token_when_the_key_that_is_not_an_rsa_key_is_listed_last
    stub_jwks([@rsa_jwk, unknown_type_jwk])

    assert_valid(id_token("signing-key"))
  end

  def test_fails_for_a_token_that_names_a_key_that_is_not_an_rsa_key
    stub_jwks([unknown_type_jwk, @rsa_jwk])

    error = assert_raises(Auth0::InvalidIdToken) { validator.validate(id_token("unknown-key")) }

    assert_equal 'Could not find a public key for Key ID (kid) "unknown-key"', error.message
  end

  def test_fails_when_none_of_the_keys_is_an_rsa_key
    stub_jwks([unknown_type_jwk])

    error = assert_raises(Auth0::InvalidIdToken) { validator.validate(id_token("signing-key")) }

    assert_equal 'Could not find a public key for Key ID (kid) "signing-key"', error.message
  end

  def test_ignores_jwks_entries_that_are_not_keys
    stub_jwks(["not a key", nil, @rsa_jwk])

    assert_valid(id_token("signing-key"))
  end

  def test_ignores_jwks_entries_without_a_key_type
    stub_jwks([{ kid: "no-kty", use: "sig" }, @rsa_jwk])

    assert_valid(id_token("signing-key"))
  end

  def test_does_not_remove_keys_from_the_cached_jwks
    stub_jwks([unknown_type_jwk, @rsa_jwk])
    algorithm = Auth0::Algorithm::RS256.jwks_url(JWKS_URL)

    validator(algorithm).validate(id_token("signing-key"))

    assert_equal 2, algorithm.jwks["keys"].length
  end

  def test_validates_a_token_when_the_jwks_only_has_rsa_keys
    stub_jwks([@rsa_jwk])

    assert_valid(id_token("signing-key"))
  end

  private

  # validate raises an Auth0::InvalidIdToken when the token is not valid
  def assert_valid(token)
    validator.validate(token)
    pass
  end

  def validator(algorithm = Auth0::Algorithm::RS256.jwks_url(JWKS_URL))
    Auth0::Mixins::Validation::IdTokenValidator.new(
      algorithm: algorithm, leeway: 60, issuer: ISSUER, audience: AUDIENCE
    )
  end

  def id_token(kid)
    now = Time.now.to_i
    claims = { "iss" => ISSUER, "sub" => "auth0|123", "aud" => AUDIENCE, "iat" => now, "exp" => now + 600 }
    JWT.encode(claims, @rsa_private, "RS256", { kid: kid })
  end

  def stub_jwks(keys)
    WebMock.stub_request(:get, JWKS_URL)
           .to_return(status: 200, body: { keys: keys }.to_json, headers: { "Content-Type" => "application/json" })
  end

  # A key of a type the jwt gem does not support
  def unknown_type_jwk
    { kty: "XYZ", kid: "unknown-key", use: "sig" }
  end

  # An RSA key without the required modulus
  def malformed_rsa_jwk
    { kty: "RSA", kid: "malformed-key", use: "sig", e: "AQAB" }
  end

  # The key type used by ML-DSA keys (RFC 9964)
  def akp_jwk
    { kty: "AKP", alg: "ML-DSA-65", kid: "pq-key", use: "sig", pub: "AAAA" }
  end

  # A key of a type the jwt gem does not support without an additional library
  def okp_jwk
    { kty: "OKP", crv: "Ed25519", kid: "okp-key", use: "sig", x: "WZYcdrb3424yJFwZVOKVftrg1SxmH1vcy-wvvyRNk9M" }
  end

  def ec_jwk
    { kty: "EC", crv: "P-256", kid: "ec-key", use: "sig",
      x: "UqYdTwmKlGfilKSH44lnBjr1C2LVK94fj6WLcFk-mD0", y: "0o2Lbv6OdAVYZuK6gVrlSy16aKp9VwVOXGvaQHirayo" }
  end
end

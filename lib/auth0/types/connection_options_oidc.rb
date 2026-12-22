# frozen_string_literal: true

module Auth0
  module Types
    # Options for the 'oidc' connection
    class ConnectionOptionsOidc < Internal::Types::Model
      field :authorization_endpoint, -> { String }, optional: true, nullable: false

      field :client_id, -> { String }, optional: false, nullable: false

      field :client_secret, -> { String }, optional: true, nullable: false

      field :connection_settings, -> { Auth0::Types::ConnectionConnectionSettings }, optional: true, nullable: false

      field :domain_aliases, -> { Internal::Types::Array[String] }, optional: true, nullable: false

      field :dpop_signing_alg, -> { Auth0::Types::ConnectionDpopSigningAlgEnum }, optional: true, nullable: false

      field :enable_pushed_authorization_requests, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :icon_url, -> { String }, optional: true, nullable: false

      field :id_token_encrypted_response_alg, -> { Auth0::Types::ConnectionIDTokenEncryptedResponseAlgEnum }, optional: true, nullable: false

      field :id_token_encrypted_response_encs, -> { Internal::Types::Array[Auth0::Types::ConnectionIDTokenEncryptedResponseEncEnum] }, optional: true, nullable: false

      field :id_token_session_expiry_supported, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :id_token_signed_response_algs, -> { Internal::Types::Array[Auth0::Types::ConnectionIDTokenSignedResponseAlgEnum] }, optional: true, nullable: false

      field :issuer, -> { String }, optional: true, nullable: false

      field :jwks_uri, -> { String }, optional: true, nullable: false

      field :oidc_metadata, -> { Auth0::Types::ConnectionOptionsOidcMetadata }, optional: true, nullable: false

      field :pushed_authorization_request_endpoint, -> { String }, optional: true, nullable: false

      field :require_id_token_encrypted_response, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :scope, -> { String }, optional: true, nullable: false

      field :send_back_channel_nonce, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :set_user_root_attributes, -> { Auth0::Types::ConnectionSetUserRootAttributesEnum }, optional: true, nullable: false

      field :tenant_domain, -> { String }, optional: true, nullable: false

      field :token_endpoint, -> { String }, optional: true, nullable: false

      field :token_endpoint_auth_method, -> { Auth0::Types::ConnectionTokenEndpointAuthMethodEnum }, optional: true, nullable: false

      field :token_endpoint_auth_signing_alg, -> { Auth0::Types::ConnectionTokenEndpointAuthSigningAlgEnum }, optional: true, nullable: false

      field :token_endpoint_jwtca_aud_format, -> { Auth0::Types::ConnectionTokenEndpointJwtcaAudFormatEnumOidc }, optional: true, nullable: false

      field :upstream_params, -> { Internal::Types::Hash[String, Auth0::Types::ConnectionUpstreamAdditionalProperties] }, optional: true, nullable: false

      field :userinfo_endpoint, -> { String }, optional: true, nullable: false

      field :use_oauth_spec_scope, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "useOauthSpecScope"

      field :non_persistent_attrs, -> { Internal::Types::Array[String] }, optional: true, nullable: false

      field :attribute_map, -> { Auth0::Types::ConnectionAttributeMapOidc }, optional: true, nullable: false

      field :discovery_url, -> { String }, optional: true, nullable: false

      field :require_userinfo_encrypted_response, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :require_userinfo_signed_response, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :type, -> { Auth0::Types::ConnectionTypeEnumOidc }, optional: true, nullable: false

      field :userinfo_encrypted_response_alg, -> { Auth0::Types::ConnectionUserinfoEncryptedResponseAlgEnum }, optional: true, nullable: false

      field :userinfo_encrypted_response_encs, -> { Internal::Types::Array[Auth0::Types::ConnectionUserinfoEncryptedResponseEncEnum] }, optional: true, nullable: false

      field :userinfo_signed_response_algs, -> { Internal::Types::Array[Auth0::Types::ConnectionUserinfoSignedResponseAlgEnum] }, optional: true, nullable: false
    end
  end
end

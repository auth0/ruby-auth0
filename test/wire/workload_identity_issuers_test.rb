# frozen_string_literal: true

require_relative "wiremock_test_case"

class WorkloadIdentityIssuersWireTest < WireMockTestCase
  def setup
    super

    @client = Auth0::Management.new(
      token: "<token>",
      base_url: WIREMOCK_BASE_URL
    )
  end

  def test_workload_identity_issuers_list_with_wiremock
    test_id = "workload_identity_issuers.list.0"

    result = @client.workload_identity_issuers.list(
      from: "from",
      take: 1,
      request_options: {
        additional_headers: {
          "X-Test-Id" => "workload_identity_issuers.list.0"
        }
      }
    )
    result.pages.next_page

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/workload-identity-issuers",
      query_params: nil,
      expected: 1
    )
  end

  def test_workload_identity_issuers_create_with_wiremock
    test_id = "workload_identity_issuers.create.0"

    @client.workload_identity_issuers.create(
      issuer: "issuer",
      jwks_uri: "jwks_uri",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "workload_identity_issuers.create.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/workload-identity-issuers",
      query_params: nil,
      expected: 1
    )
  end

  def test_workload_identity_issuers_get_with_wiremock
    test_id = "workload_identity_issuers.get.0"

    @client.workload_identity_issuers.get(
      issuer_id: "issuer_id",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "workload_identity_issuers.get.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/workload-identity-issuers/issuer_id",
      query_params: nil,
      expected: 1
    )
  end

  def test_workload_identity_issuers_delete_with_wiremock
    test_id = "workload_identity_issuers.delete.0"

    @client.workload_identity_issuers.delete(
      issuer_id: "issuer_id",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "workload_identity_issuers.delete.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/workload-identity-issuers/issuer_id",
      query_params: nil,
      expected: 1
    )
  end

  def test_workload_identity_issuers_update_with_wiremock
    test_id = "workload_identity_issuers.update.0"

    @client.workload_identity_issuers.update(
      issuer_id: "issuer_id",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "workload_identity_issuers.update.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/workload-identity-issuers/issuer_id",
      query_params: nil,
      expected: 1
    )
  end
end

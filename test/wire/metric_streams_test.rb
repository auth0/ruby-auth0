# frozen_string_literal: true

require_relative "wiremock_test_case"

class MetricStreamsWireTest < WireMockTestCase
  def setup
    super

    @client = Auth0::Management.new(
      token: "<token>",
      base_url: WIREMOCK_BASE_URL
    )
  end

  def test_metric_streams_list_with_wiremock
    test_id = "metric_streams.list.0"

    result = @client.metric_streams.list(
      from: "from",
      take: 1,
      request_options: {
        additional_headers: {
          "X-Test-Id" => "metric_streams.list.0"
        }
      }
    )
    result.pages.next_page

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/metric-streams",
      query_params: nil,
      expected: 1
    )
  end

  def test_metric_streams_create_with_wiremock
    test_id = "metric_streams.create.0"

    @client.metric_streams.create(
      name: "name",
      subscriptions: [{
        metric_type: "auth0.api_request.count"
      }],
      destination: {
        type: "datadog",
        configuration: {
          site: "site",
          api_key: "api_key"
        }
      },
      request_options: {
        additional_headers: {
          "X-Test-Id" => "metric_streams.create.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/metric-streams",
      query_params: nil,
      expected: 1
    )
  end

  def test_metric_streams_get_with_wiremock
    test_id = "metric_streams.get.0"

    @client.metric_streams.get(
      id: "id",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "metric_streams.get.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/metric-streams/id",
      query_params: nil,
      expected: 1
    )
  end

  def test_metric_streams_delete_with_wiremock
    test_id = "metric_streams.delete.0"

    @client.metric_streams.delete(
      id: "id",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "metric_streams.delete.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/metric-streams/id",
      query_params: nil,
      expected: 1
    )
  end

  def test_metric_streams_update_with_wiremock
    test_id = "metric_streams.update.0"

    @client.metric_streams.update(
      id: "id",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "metric_streams.update.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/metric-streams/id",
      query_params: nil,
      expected: 1
    )
  end
end

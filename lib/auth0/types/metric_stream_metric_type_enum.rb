# frozen_string_literal: true

module Auth0
  module Types
    module MetricStreamMetricTypeEnum
      extend Auth0::Internal::Types::Enum

      AUTH0API_REQUEST_COUNT = "auth0.api_request.count"
      METRICS_BRIDGE_API_REQUEST = "metrics_bridge.api_request"
    end
  end
end

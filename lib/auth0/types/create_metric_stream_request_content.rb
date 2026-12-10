# frozen_string_literal: true

module Auth0
  module Types
    class CreateMetricStreamRequestContent < Internal::Types::Model
      extend Auth0::Internal::Types::Union

      member -> { Auth0::Types::CreateMetricStreamDatadogRequestContent }

      member -> { Auth0::Types::CreateMetricStreamOtlpRequestContent }

      member -> { Auth0::Types::CreateMetricStreamCloudWatchRequestContent }
    end
  end
end

# frozen_string_literal: true

module Auth0
  module Types
    class MetricStreamDestinationPatch < Internal::Types::Model
      extend Auth0::Internal::Types::Union

      member -> { Auth0::Types::DatadogMetricStreamDestination }

      member -> { Auth0::Types::OtlpMetricStreamDestination }

      member -> { Auth0::Types::CloudWatchMetricStreamDestination }
    end
  end
end

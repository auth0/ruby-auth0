# frozen_string_literal: true

module Auth0
  module Types
    class CreateMetricStreamResponseContent < Internal::Types::Model
      extend Auth0::Internal::Types::Union

      member -> { Auth0::Types::DatadogMetricStream }

      member -> { Auth0::Types::OtlpMetricStream }

      member -> { Auth0::Types::CloudWatchMetricStream }
    end
  end
end

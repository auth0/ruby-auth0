# frozen_string_literal: true

module Auth0
  module Types
    class DatadogMetricStreamDestinationResponse < Internal::Types::Model
      field :type, -> { Auth0::Types::DatadogDestinationTypeEnum }, optional: false, nullable: false

      field :configuration, -> { Auth0::Types::DatadogMetricStreamConfigResponse }, optional: false, nullable: false
    end
  end
end

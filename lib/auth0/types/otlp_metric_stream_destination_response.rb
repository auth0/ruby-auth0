# frozen_string_literal: true

module Auth0
  module Types
    class OtlpMetricStreamDestinationResponse < Internal::Types::Model
      field :type, -> { Auth0::Types::OtlpDestinationTypeEnum }, optional: false, nullable: false

      field :configuration, -> { Auth0::Types::OtlpMetricStreamConfigResponse }, optional: false, nullable: false
    end
  end
end

# frozen_string_literal: true

module Auth0
  module Types
    class CloudWatchMetricStreamDestination < Internal::Types::Model
      field :type, -> { Auth0::Types::CloudWatchDestinationTypeEnum }, optional: false, nullable: false

      field :configuration, -> { Auth0::Types::CloudWatchMetricStreamConfiguration }, optional: false, nullable: false
    end
  end
end

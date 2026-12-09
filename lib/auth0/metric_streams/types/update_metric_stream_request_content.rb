# frozen_string_literal: true

module Auth0
  module MetricStreams
    module Types
      class UpdateMetricStreamRequestContent < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :name, -> { String }, optional: true, nullable: false

        field :subscriptions, -> { Internal::Types::Array[Auth0::Types::MetricTypes] }, optional: true, nullable: false

        field :status, -> { Auth0::Types::MetricStreamStatusEnum }, optional: true, nullable: false

        field :destination, -> { Auth0::Types::MetricStreamDestinationPatch }, optional: true, nullable: false
      end
    end
  end
end

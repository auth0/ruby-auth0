# frozen_string_literal: true

module Auth0
  module Types
    class CreateMetricStreamOtlpRequestContent < Internal::Types::Model
      field :name, -> { String }, optional: false, nullable: false

      field :subscriptions, -> { Internal::Types::Array[Auth0::Types::MetricTypes] }, optional: false, nullable: false

      field :status, -> { Auth0::Types::MetricStreamStatusEnum }, optional: true, nullable: false

      field :destination, -> { Auth0::Types::OtlpMetricStreamDestination }, optional: false, nullable: false
    end
  end
end

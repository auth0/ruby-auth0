# frozen_string_literal: true

module Auth0
  module Types
    # Configuration specific to a Datadog destination.
    class DatadogMetricStreamConfiguration < Internal::Types::Model
      field :site, -> { String }, optional: false, nullable: false

      field :api_key, -> { String }, optional: false, nullable: false
    end
  end
end

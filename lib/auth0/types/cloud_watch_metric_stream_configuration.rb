# frozen_string_literal: true

module Auth0
  module Types
    # Configuration specific to an AWS CloudWatch destination.
    class CloudWatchMetricStreamConfiguration < Internal::Types::Model
      field :region, -> { String }, optional: false, nullable: false

      field :api_key, -> { String }, optional: false, nullable: false
    end
  end
end

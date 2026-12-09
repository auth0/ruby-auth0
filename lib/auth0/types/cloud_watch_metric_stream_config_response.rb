# frozen_string_literal: true

module Auth0
  module Types
    # Configuration specific to an AWS CloudWatch destination.
    class CloudWatchMetricStreamConfigResponse < Internal::Types::Model
      field :region, -> { String }, optional: false, nullable: false
    end
  end
end

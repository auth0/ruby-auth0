# frozen_string_literal: true

module Auth0
  module Types
    class WorkloadIdentityIssuerMapping < Internal::Types::Model
      field :source_claim, -> { String }, optional: false, nullable: false

      field :target_claim, -> { String }, optional: false, nullable: false
    end
  end
end

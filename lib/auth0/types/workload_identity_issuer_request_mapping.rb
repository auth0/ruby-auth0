# frozen_string_literal: true

module Auth0
  module Types
    # A claim mapping in a request body. Unknown properties are ignored.
    class WorkloadIdentityIssuerRequestMapping < Internal::Types::Model
      field :source_claim, -> { String }, optional: false, nullable: false

      field :target_claim, -> { String }, optional: false, nullable: false
    end
  end
end

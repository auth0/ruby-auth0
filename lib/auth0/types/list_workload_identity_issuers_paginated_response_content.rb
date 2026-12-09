# frozen_string_literal: true

module Auth0
  module Types
    # Checkpoint paginated list of workload identity issuers, newest first.
    class ListWorkloadIdentityIssuersPaginatedResponseContent < Internal::Types::Model
      field :next_, -> { String }, optional: true, nullable: false, api_name: "next"

      field :workload_identity_issuers, -> { Internal::Types::Array[Auth0::Types::WorkloadIdentityIssuer] }, optional: false, nullable: false
    end
  end
end

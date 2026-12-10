# frozen_string_literal: true

module Auth0
  module WorkloadIdentityIssuers
    module Types
      class CreateWorkloadIdentityIssuerRequestContent < Internal::Types::Model
        field :display_name, -> { String }, optional: true, nullable: false

        field :issuer, -> { String }, optional: false, nullable: false

        field :jwks_uri, -> { String }, optional: false, nullable: false

        field :mappings, -> { Internal::Types::Array[Auth0::Types::WorkloadIdentityIssuerRequestMapping] }, optional: true, nullable: false
      end
    end
  end
end

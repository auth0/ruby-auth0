# frozen_string_literal: true

module Auth0
  module Types
    class WorkloadIdentityIssuer < Internal::Types::Model
      field :id, -> { String }, optional: true, nullable: false

      field :display_name, -> { String }, optional: true, nullable: false

      field :issuer, -> { String }, optional: false, nullable: false

      field :jwks_uri, -> { String }, optional: false, nullable: false

      field :mappings, -> { Internal::Types::Array[Auth0::Types::WorkloadIdentityIssuerMapping] }, optional: false, nullable: false

      field :created_at, -> { String }, optional: true, nullable: false

      field :updated_at, -> { String }, optional: true, nullable: false
    end
  end
end

# frozen_string_literal: true

module Auth0
  module Types
    class ClientAuthenticationMethodWorkloadFederationRule < Internal::Types::Model
      field :claim, -> { String }, optional: false, nullable: false

      field :pattern, -> { String }, optional: false, nullable: false
    end
  end
end

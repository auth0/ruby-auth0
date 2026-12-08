# frozen_string_literal: true

module Auth0
  module Types
    # Defines the workload_federation client authentication method. If this property is defined, the client is enabled
    # to use the Workload Federation authentication method. It can only be set when the client is created, and the
    # authentication method cannot be changed afterwards. Its issuer_id and rules can be updated, provided that rules
    # are not set without an issuer_id and all rule claims are mapped by the referenced issuer
    class ClientAuthenticationMethodWorkloadFederation < Internal::Types::Model
      field :issuer_id, -> { String }, optional: true, nullable: false

      field :rules, -> { Internal::Types::Array[Auth0::Types::ClientAuthenticationMethodWorkloadFederationRule] }, optional: true, nullable: false
    end
  end
end

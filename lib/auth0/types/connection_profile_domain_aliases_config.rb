# frozen_string_literal: true

module Auth0
  module Types
    # Domain aliases settings for connections created from this profile.
    class ConnectionProfileDomainAliasesConfig < Internal::Types::Model
      field :domain_verification, -> { Auth0::Types::ConnectionProfileDomainAliasesConfigDomainVerificationEnum }, optional: false, nullable: false
    end
  end
end

# frozen_string_literal: true

module Auth0
  module Types
    # Controls whether third-party clients can access organizations using this template.
    class OrganizationTemplateThirdPartyClientAccess < Internal::Types::Model
      field :default_value, -> { Auth0::Types::OrganizationTemplateThirdPartyClientAccessDefaultValueEnum }, optional: false, nullable: false

      field :allowed_values, -> { Internal::Types::Array[Auth0::Types::OrganizationTemplateThirdPartyClientAccessEnum] }, optional: false, nullable: false
    end
  end
end

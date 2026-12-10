# frozen_string_literal: true

module Auth0
  module Types
    class PageComponentAuth0MyOrganizationSSOProviderManagement < Internal::Types::Model
      field :config, -> { Auth0::Types::PageComponentAuth0MyOrganizationSSOProviderManagementConfig }, optional: true, nullable: false
    end
  end
end

# frozen_string_literal: true

module Auth0
  module Types
    module EventStreamCloudEventContextOriginTypeEnum
      extend Auth0::Internal::Types::Enum

      MY_ORGANIZATION_API = "my-organization-api"
      AUTHENTICATION_API = "authentication-api"
      MANAGEMENT_API = "management-api"
      MY_ACCOUNT_API = "my-account-api"
      SCIM_API = "scim-api"
    end
  end
end

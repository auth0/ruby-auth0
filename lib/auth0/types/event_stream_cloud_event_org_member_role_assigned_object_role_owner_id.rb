# frozen_string_literal: true

module Auth0
  module Types
    # The owner of the role: the organization ID for organization roles, or `auth0` for
    # Auth0-managed system roles. Not present for other tenant roles.
    class EventStreamCloudEventOrgMemberRoleAssignedObjectRoleOwnerID < Internal::Types::Model
      extend Auth0::Internal::Types::Union

      member -> { String }

      member -> { Auth0::Types::EventStreamCloudEventOrgMemberRoleAssignedObjectRoleOwnerID1Enum }
    end
  end
end

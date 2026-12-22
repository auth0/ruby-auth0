# frozen_string_literal: true

module Auth0
  module Types
    # The scope of the role.
    class EventStreamCloudEventOrgMemberRoleAssignedObjectRoleType < Internal::Types::Model
      extend Auth0::Internal::Types::Union

      member -> { Auth0::Types::EventStreamCloudEventOrgMemberRoleAssignedObjectRoleType0Enum }

      member -> { Auth0::Types::EventStreamCloudEventOrgMemberRoleAssignedObjectRoleType1Enum }
    end
  end
end

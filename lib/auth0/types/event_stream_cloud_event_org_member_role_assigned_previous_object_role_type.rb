# frozen_string_literal: true

module Auth0
  module Types
    # The scope of the role.
    class EventStreamCloudEventOrgMemberRoleAssignedPreviousObjectRoleType < Internal::Types::Model
      extend Auth0::Internal::Types::Union

      member -> { Auth0::Types::EventStreamCloudEventOrgMemberRoleAssignedPreviousObjectRoleType0Enum }

      member -> { Auth0::Types::EventStreamCloudEventOrgMemberRoleAssignedPreviousObjectRoleType1Enum }
    end
  end
end

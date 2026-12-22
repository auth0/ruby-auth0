# frozen_string_literal: true

module Auth0
  module Types
    # The scope of the role.
    class EventStreamCloudEventOrgMemberRoleDeletedObjectRoleType < Internal::Types::Model
      extend Auth0::Internal::Types::Union

      member -> { Auth0::Types::EventStreamCloudEventOrgMemberRoleDeletedObjectRoleType0Enum }

      member -> { Auth0::Types::EventStreamCloudEventOrgMemberRoleDeletedObjectRoleType1Enum }
    end
  end
end

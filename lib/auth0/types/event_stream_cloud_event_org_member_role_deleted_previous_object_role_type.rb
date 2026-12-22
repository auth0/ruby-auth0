# frozen_string_literal: true

module Auth0
  module Types
    # The scope of the role.
    class EventStreamCloudEventOrgMemberRoleDeletedPreviousObjectRoleType < Internal::Types::Model
      extend Auth0::Internal::Types::Union

      member -> { Auth0::Types::EventStreamCloudEventOrgMemberRoleDeletedPreviousObjectRoleType0Enum }

      member -> { Auth0::Types::EventStreamCloudEventOrgMemberRoleDeletedPreviousObjectRoleType1Enum }
    end
  end
end

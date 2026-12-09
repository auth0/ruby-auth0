# frozen_string_literal: true

module Auth0
  module Types
    # The scope of the role.
    class EventStreamCloudEventRoleDeletedObjectType < Internal::Types::Model
      extend Auth0::Internal::Types::Union

      member -> { Auth0::Types::EventStreamCloudEventRoleDeletedObjectType0Enum }

      member -> { Auth0::Types::EventStreamCloudEventRoleDeletedObjectType1Enum }
    end
  end
end

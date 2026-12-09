# frozen_string_literal: true

module Auth0
  module Types
    # The scope of the role.
    class EventStreamCloudEventRoleDeletedPreviousObjectType < Internal::Types::Model
      extend Auth0::Internal::Types::Union

      member -> { Auth0::Types::EventStreamCloudEventRoleDeletedPreviousObjectType0Enum }

      member -> { Auth0::Types::EventStreamCloudEventRoleDeletedPreviousObjectType1Enum }
    end
  end
end

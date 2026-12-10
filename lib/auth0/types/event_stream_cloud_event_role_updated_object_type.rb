# frozen_string_literal: true

module Auth0
  module Types
    # The scope of the role.
    class EventStreamCloudEventRoleUpdatedObjectType < Internal::Types::Model
      extend Auth0::Internal::Types::Union

      member -> { Auth0::Types::EventStreamCloudEventRoleUpdatedObjectType0Enum }

      member -> { Auth0::Types::EventStreamCloudEventRoleUpdatedObjectType1Enum }
    end
  end
end

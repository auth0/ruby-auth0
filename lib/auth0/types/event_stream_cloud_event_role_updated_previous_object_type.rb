# frozen_string_literal: true

module Auth0
  module Types
    # The scope of the role.
    class EventStreamCloudEventRoleUpdatedPreviousObjectType < Internal::Types::Model
      extend Auth0::Internal::Types::Union

      member -> { Auth0::Types::EventStreamCloudEventRoleUpdatedPreviousObjectType0Enum }

      member -> { Auth0::Types::EventStreamCloudEventRoleUpdatedPreviousObjectType1Enum }
    end
  end
end

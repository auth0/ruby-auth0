# frozen_string_literal: true

module Auth0
  module Types
    # The scope of the role.
    class EventStreamCloudEventRoleCreatedPreviousObjectType < Internal::Types::Model
      extend Auth0::Internal::Types::Union

      member -> { Auth0::Types::EventStreamCloudEventRoleCreatedPreviousObjectType0Enum }

      member -> { Auth0::Types::EventStreamCloudEventRoleCreatedPreviousObjectType1Enum }
    end
  end
end

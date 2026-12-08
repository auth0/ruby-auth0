# frozen_string_literal: true

module Auth0
  module Types
    # The event content.
    class EventStreamCloudEventUserRoleAssignedObject < Internal::Types::Model
      field :user, -> { Auth0::Types::EventStreamCloudEventUserRoleAssignedObjectUser }, optional: false, nullable: false

      field :role, -> { Auth0::Types::EventStreamCloudEventUserRoleAssignedObjectRole }, optional: false, nullable: false
    end
  end
end

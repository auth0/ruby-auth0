# frozen_string_literal: true

module Auth0
  module Types
    # The event content as it was prior to the change described by this event, when applicable.
    class EventStreamCloudEventUserRoleDeletedPreviousObject < Internal::Types::Model
      field :user, -> { Auth0::Types::EventStreamCloudEventUserRoleDeletedPreviousObjectUser }, optional: false, nullable: false

      field :role, -> { Auth0::Types::EventStreamCloudEventUserRoleDeletedPreviousObjectRole }, optional: false, nullable: false
    end
  end
end

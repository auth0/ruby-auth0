# frozen_string_literal: true

module Auth0
  module Types
    # The event content.
    class EventStreamCloudEventUserRoleDeletedObject < Internal::Types::Model
      field :user, -> { Auth0::Types::EventStreamCloudEventUserRoleDeletedObjectUser }, optional: false, nullable: false

      field :role, -> { Auth0::Types::EventStreamCloudEventUserRoleDeletedObjectRole }, optional: false, nullable: false
    end
  end
end

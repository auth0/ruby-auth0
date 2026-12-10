# frozen_string_literal: true

module Auth0
  module Types
    # SSE message for role.created.
    class EventStreamCloudEventRoleCreated < Internal::Types::Model
      field :offset, -> { String }, optional: false, nullable: false

      field :event, -> { Auth0::Types::EventStreamCloudEventRoleCreatedCloudEvent }, optional: false, nullable: false
    end
  end
end

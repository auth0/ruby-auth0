# frozen_string_literal: true

module Auth0
  module Types
    # SSE message for role.updated.
    class EventStreamCloudEventRoleUpdated < Internal::Types::Model
      field :offset, -> { String }, optional: false, nullable: false

      field :event, -> { Auth0::Types::EventStreamCloudEventRoleUpdatedCloudEvent }, optional: false, nullable: false
    end
  end
end

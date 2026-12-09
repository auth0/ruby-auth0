# frozen_string_literal: true

module Auth0
  module Types
    # SSE message for organization.client.updated.
    class EventStreamCloudEventOrgClientUpdated < Internal::Types::Model
      field :offset, -> { String }, optional: false, nullable: false

      field :event, -> { Auth0::Types::EventStreamCloudEventOrgClientUpdatedCloudEvent }, optional: false, nullable: false
    end
  end
end

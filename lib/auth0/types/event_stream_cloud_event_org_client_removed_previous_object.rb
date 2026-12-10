# frozen_string_literal: true

module Auth0
  module Types
    # The event content as it was prior to the change described by this event, when applicable.
    class EventStreamCloudEventOrgClientRemovedPreviousObject < Internal::Types::Model
      field :organization, -> { Auth0::Types::EventStreamCloudEventOrgClientRemovedPreviousObjectOrganization }, optional: false, nullable: false

      field :client, -> { Auth0::Types::EventStreamCloudEventOrgClientRemovedPreviousObjectClient }, optional: false, nullable: false
    end
  end
end

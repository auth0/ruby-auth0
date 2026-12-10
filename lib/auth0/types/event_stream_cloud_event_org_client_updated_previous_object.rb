# frozen_string_literal: true

module Auth0
  module Types
    # The event content as it was prior to the change described by this event, when applicable.
    class EventStreamCloudEventOrgClientUpdatedPreviousObject < Internal::Types::Model
      field :organization, -> { Auth0::Types::EventStreamCloudEventOrgClientUpdatedPreviousObjectOrganization }, optional: false, nullable: false

      field :client, -> { Auth0::Types::EventStreamCloudEventOrgClientUpdatedPreviousObjectClient }, optional: false, nullable: false

      field :use_for_member_access, -> { Internal::Types::Boolean }, optional: true, nullable: false
    end
  end
end

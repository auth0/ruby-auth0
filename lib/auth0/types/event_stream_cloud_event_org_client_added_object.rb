# frozen_string_literal: true

module Auth0
  module Types
    # The event content.
    class EventStreamCloudEventOrgClientAddedObject < Internal::Types::Model
      field :organization, -> { Auth0::Types::EventStreamCloudEventOrgClientAddedObjectOrganization }, optional: false, nullable: false

      field :client, -> { Auth0::Types::EventStreamCloudEventOrgClientAddedObjectClient }, optional: false, nullable: false

      field :use_for_member_access, -> { Internal::Types::Boolean }, optional: true, nullable: false
    end
  end
end

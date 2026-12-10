# frozen_string_literal: true

module Auth0
  module Types
    # The event content.
    class EventStreamCloudEventOrgClientRemovedObject < Internal::Types::Model
      field :organization, -> { Auth0::Types::EventStreamCloudEventOrgClientRemovedObjectOrganization }, optional: false, nullable: false

      field :client, -> { Auth0::Types::EventStreamCloudEventOrgClientRemovedObjectClient }, optional: false, nullable: false
    end
  end
end

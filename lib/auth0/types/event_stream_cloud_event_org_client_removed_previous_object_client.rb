# frozen_string_literal: true

module Auth0
  module Types
    # A reference to a client containing only the client ID.
    class EventStreamCloudEventOrgClientRemovedPreviousObjectClient < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false
    end
  end
end

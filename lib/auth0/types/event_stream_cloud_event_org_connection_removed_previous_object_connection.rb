# frozen_string_literal: true

module Auth0
  module Types
    # A reference to a connection containing only the connection ID.
    class EventStreamCloudEventOrgConnectionRemovedPreviousObjectConnection < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false
    end
  end
end

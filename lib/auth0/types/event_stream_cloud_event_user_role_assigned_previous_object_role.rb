# frozen_string_literal: true

module Auth0
  module Types
    # The role that was assigned or removed.
    class EventStreamCloudEventUserRoleAssignedPreviousObjectRole < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :name, -> { String }, optional: false, nullable: false
    end
  end
end

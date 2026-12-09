# frozen_string_literal: true

module Auth0
  module Types
    # The user to whom the role is assigned or from whom it was removed.
    class EventStreamCloudEventUserRoleAssignedPreviousObjectUser < Internal::Types::Model
      field :user_id, -> { String }, optional: false, nullable: false
    end
  end
end

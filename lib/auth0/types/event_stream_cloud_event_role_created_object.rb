# frozen_string_literal: true

module Auth0
  module Types
    # The event content.
    class EventStreamCloudEventRoleCreatedObject < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :name, -> { String }, optional: false, nullable: false

      field :description, -> { String }, optional: true, nullable: false

      field :type, -> { Auth0::Types::EventStreamCloudEventRoleCreatedObjectType }, optional: false, nullable: false

      field :owner_id, -> { Auth0::Types::EventStreamCloudEventRoleCreatedObjectOwnerID }, optional: true, nullable: false
    end
  end
end

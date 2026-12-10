# frozen_string_literal: true

module Auth0
  module Types
    # The event content.
    class EventStreamCloudEventRoleDeletedObject < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :name, -> { String }, optional: false, nullable: false

      field :description, -> { String }, optional: true, nullable: false

      field :type, -> { Auth0::Types::EventStreamCloudEventRoleDeletedObjectType }, optional: false, nullable: false

      field :owner_id, -> { Auth0::Types::EventStreamCloudEventRoleDeletedObjectOwnerID }, optional: true, nullable: false
    end
  end
end

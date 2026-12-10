# frozen_string_literal: true

module Auth0
  module Types
    # The event content as it was prior to the change described by this event, when applicable.
    class EventStreamCloudEventRoleUpdatedPreviousObject < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :name, -> { String }, optional: false, nullable: false

      field :description, -> { String }, optional: true, nullable: false

      field :type, -> { Auth0::Types::EventStreamCloudEventRoleUpdatedPreviousObjectType }, optional: false, nullable: false

      field :owner_id, -> { Auth0::Types::EventStreamCloudEventRoleUpdatedPreviousObjectOwnerID }, optional: true, nullable: false
    end
  end
end

# frozen_string_literal: true

module Auth0
  module Types
    # Represents an event that occurs when a role is removed from a user at tenant level.
    class EventStreamCloudEventUserRoleDeletedCloudEvent < Internal::Types::Model
      field :specversion, -> { Auth0::Types::EventStreamCloudEventSpecVersionEnum }, optional: false, nullable: false

      field :type, -> { Auth0::Types::EventStreamCloudEventUserRoleDeletedCloudEventTypeEnum }, optional: false, nullable: false

      field :source, -> { String }, optional: false, nullable: false

      field :id, -> { String }, optional: false, nullable: false

      field :time, -> { String }, optional: false, nullable: false

      field :data, -> { Auth0::Types::EventStreamCloudEventUserRoleDeletedData }, optional: false, nullable: false

      field :a0tenant, -> { String }, optional: false, nullable: false

      field :a0stream, -> { String }, optional: true, nullable: false

      field :a0purpose, -> { Auth0::Types::EventStreamCloudEventA0PurposeEnum }, optional: true, nullable: false
    end
  end
end

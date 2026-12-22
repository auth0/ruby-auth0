# frozen_string_literal: true

module Auth0
  module Types
    # The role assigned to the user in the organization.
    class EventStreamCloudEventOrgMemberRoleDeletedPreviousObjectRole < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :name, -> { String }, optional: false, nullable: false

      field :type, -> { Auth0::Types::EventStreamCloudEventOrgMemberRoleDeletedPreviousObjectRoleType }, optional: true, nullable: false

      field :owner_id, -> { Auth0::Types::EventStreamCloudEventOrgMemberRoleDeletedPreviousObjectRoleOwnerID }, optional: true, nullable: false
    end
  end
end

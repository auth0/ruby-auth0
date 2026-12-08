# frozen_string_literal: true

module Auth0
  module Types
    module EventStreamSubscribeEventsEventTypeEnum
      extend Auth0::Internal::Types::Enum

      CONNECTION_CREATED = "connection.created"
      CONNECTION_DELETED = "connection.deleted"
      CONNECTION_UPDATED = "connection.updated"
      GROUP_CREATED = "group.created"
      GROUP_DELETED = "group.deleted"
      GROUP_MEMBER_ADDED = "group.member.added"
      GROUP_MEMBER_DELETED = "group.member.deleted"
      GROUP_ROLE_ASSIGNED = "group.role.assigned"
      GROUP_ROLE_DELETED = "group.role.deleted"
      GROUP_UPDATED = "group.updated"
      ORGANIZATION_CLIENT_ADDED = "organization.client.added"
      ORGANIZATION_CLIENT_REMOVED = "organization.client.removed"
      ORGANIZATION_CLIENT_UPDATED = "organization.client.updated"
      ORGANIZATION_CONNECTION_ADDED = "organization.connection.added"
      ORGANIZATION_CONNECTION_REMOVED = "organization.connection.removed"
      ORGANIZATION_CONNECTION_UPDATED = "organization.connection.updated"
      ORGANIZATION_CREATED = "organization.created"
      ORGANIZATION_DELETED = "organization.deleted"
      ORGANIZATION_GROUP_ROLE_ASSIGNED = "organization.group.role.assigned"
      ORGANIZATION_GROUP_ROLE_DELETED = "organization.group.role.deleted"
      ORGANIZATION_MEMBER_ADDED = "organization.member.added"
      ORGANIZATION_MEMBER_DELETED = "organization.member.deleted"
      ORGANIZATION_MEMBER_ROLE_ASSIGNED = "organization.member.role.assigned"
      ORGANIZATION_MEMBER_ROLE_DELETED = "organization.member.role.deleted"
      ORGANIZATION_UPDATED = "organization.updated"
      ROLE_CREATED = "role.created"
      ROLE_DELETED = "role.deleted"
      ROLE_UPDATED = "role.updated"
      USER_CREATED = "user.created"
      USER_DELETED = "user.deleted"
      USER_ROLE_ASSIGNED = "user.role.assigned"
      USER_ROLE_DELETED = "user.role.deleted"
      USER_UPDATED = "user.updated"
    end
  end
end

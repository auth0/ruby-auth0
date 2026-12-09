# frozen_string_literal: true

module Auth0
  module Types
    class CreatePhoneTemplateResponseContent < Internal::Types::Model
      field :id, -> { String }, optional: true, nullable: false

      field :channel, -> { String }, optional: true, nullable: false

      field :customizable, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :tenant, -> { String }, optional: true, nullable: false

      field :content, -> { Auth0::Types::PhoneTemplateContent }, optional: false, nullable: false

      field :type, -> { Auth0::Types::PhoneTemplateNotificationTypeEnum }, optional: false, nullable: false

      field :disabled, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :created_at, -> { String }, optional: false, nullable: false

      field :updated_at, -> { String }, optional: false, nullable: false
    end
  end
end

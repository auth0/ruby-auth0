# frozen_string_literal: true

module Auth0
  module Types
    module FormFieldTypeEnum
      extend Auth0::Internal::Types::Enum

      BOOLEAN = "BOOLEAN"
      CARDS = "CARDS"
      CHOICE = "CHOICE"
      CUSTOM = "CUSTOM"
      DATE = "DATE"
      DROPDOWN = "DROPDOWN"
      EMAIL = "EMAIL"
      FILE = "FILE"
      LEGAL = "LEGAL"
      NUMBER = "NUMBER"
      PASSWORD = "PASSWORD"
      PAYMENT = "PAYMENT"
      SOCIAL = "SOCIAL"
      TEL = "TEL"
      TEXT = "TEXT"
      URL = "URL"
    end
  end
end

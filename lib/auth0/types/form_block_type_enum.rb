# frozen_string_literal: true

module Auth0
  module Types
    module FormBlockTypeEnum
      extend Auth0::Internal::Types::Enum

      DIVIDER = "DIVIDER"
      HTML = "HTML"
      IMAGE = "IMAGE"
      JUMP_BUTTON = "JUMP_BUTTON"
      RESEND_BUTTON = "RESEND_BUTTON"
      NEXT_BUTTON = "NEXT_BUTTON"
      PREVIOUS_BUTTON = "PREVIOUS_BUTTON"
      RICH_TEXT = "RICH_TEXT"
    end
  end
end

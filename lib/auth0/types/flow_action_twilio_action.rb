# frozen_string_literal: true

module Auth0
  module Types
    module FlowActionTwilioAction
      extend Auth0::Internal::Types::Enum

      MAKE_CALL = "MAKE_CALL"
      SEND_SMS = "SEND_SMS"
    end
  end
end

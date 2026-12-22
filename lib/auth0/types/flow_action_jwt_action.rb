# frozen_string_literal: true

module Auth0
  module Types
    module FlowActionJwtAction
      extend Auth0::Internal::Types::Enum

      DECODE_JWT = "DECODE_JWT"
      SIGN_JWT = "SIGN_JWT"
      VERIFY_JWT = "VERIFY_JWT"
    end
  end
end

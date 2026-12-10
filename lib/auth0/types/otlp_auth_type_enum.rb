# frozen_string_literal: true

module Auth0
  module Types
    module OtlpAuthTypeEnum
      extend Auth0::Internal::Types::Enum

      BEARER = "bearer"
      API_KEY = "api_key"
      BASIC = "basic"
    end
  end
end

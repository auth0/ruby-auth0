# frozen_string_literal: true

module Auth0
  module Types
    module ConnectionUserinfoEncryptedResponseEncEnum
      extend Auth0::Internal::Types::Enum

      A128CBC_HS256 = "A128CBC-HS256"
      A192CBC_HS384 = "A192CBC-HS384"
      A256CBC_HS512 = "A256CBC-HS512"
      A128GCM = "A128GCM"
      A192GCM = "A192GCM"
      A256GCM = "A256GCM"
    end
  end
end

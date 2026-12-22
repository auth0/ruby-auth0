# frozen_string_literal: true

module Auth0
  module Types
    module ConnectionUserinfoEncryptedResponseAlgEnum
      extend Auth0::Internal::Types::Enum

      RSA_OAEP256 = "RSA-OAEP-256"
      RSA_OAEP384 = "RSA-OAEP-384"
      RSA_OAEP512 = "RSA-OAEP-512"
      ECDH_ES = "ECDH-ES"
      ECDH_ES_A128KW = "ECDH-ES+A128KW"
      ECDH_ES_A192KW = "ECDH-ES+A192KW"
      ECDH_ES_A256KW = "ECDH-ES+A256KW"
    end
  end
end

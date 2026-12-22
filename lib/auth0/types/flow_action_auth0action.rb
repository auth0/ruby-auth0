# frozen_string_literal: true

module Auth0
  module Types
    module FlowActionAuth0Action
      extend Auth0::Internal::Types::Enum

      CREATE_USER = "CREATE_USER"
      GET_USER = "GET_USER"
      UPDATE_USER = "UPDATE_USER"
      SEND_REQUEST = "SEND_REQUEST"
      SEND_EMAIL = "SEND_EMAIL"
      SEND_SMS = "SEND_SMS"
      MAKE_CALL = "MAKE_CALL"
    end
  end
end

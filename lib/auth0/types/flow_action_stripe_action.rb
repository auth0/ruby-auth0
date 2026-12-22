# frozen_string_literal: true

module Auth0
  module Types
    module FlowActionStripeAction
      extend Auth0::Internal::Types::Enum

      ADD_TAX_ID = "ADD_TAX_ID"
      CREATE_CUSTOMER = "CREATE_CUSTOMER"
      CREATE_PORTAL_SESSION = "CREATE_PORTAL_SESSION"
      DELETE_TAX_ID = "DELETE_TAX_ID"
      FIND_CUSTOMERS = "FIND_CUSTOMERS"
      GET_CUSTOMER = "GET_CUSTOMER"
      UPDATE_CUSTOMER = "UPDATE_CUSTOMER"
    end
  end
end

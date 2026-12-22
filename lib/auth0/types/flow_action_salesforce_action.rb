# frozen_string_literal: true

module Auth0
  module Types
    module FlowActionSalesforceAction
      extend Auth0::Internal::Types::Enum

      CREATE_LEAD = "CREATE_LEAD"
      GET_LEAD = "GET_LEAD"
      SEARCH_LEADS = "SEARCH_LEADS"
      UPDATE_LEAD = "UPDATE_LEAD"
    end
  end
end

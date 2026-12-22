# frozen_string_literal: true

module Auth0
  module Types
    module FlowActionFlowAction
      extend Auth0::Internal::Types::Enum

      BOOLEAN_CONDITION = "BOOLEAN_CONDITION"
      DELAY_FLOW = "DELAY_FLOW"
      DO_NOTHING = "DO_NOTHING"
      ERROR_MESSAGE = "ERROR_MESSAGE"
      MAP_VALUE = "MAP_VALUE"
      RETURN_JSON = "RETURN_JSON"
      STORE_VARS = "STORE_VARS"
    end
  end
end

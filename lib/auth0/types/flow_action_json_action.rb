# frozen_string_literal: true

module Auth0
  module Types
    module FlowActionJSONAction
      extend Auth0::Internal::Types::Enum

      CREATE_JSON = "CREATE_JSON"
      PARSE_JSON = "PARSE_JSON"
      SERIALIZE_JSON = "SERIALIZE_JSON"
    end
  end
end

# frozen_string_literal: true

module Auth0
  module Types
    module FlowActionAirtableAction
      extend Auth0::Internal::Types::Enum

      CREATE_RECORD = "CREATE_RECORD"
      LIST_RECORDS = "LIST_RECORDS"
      UPDATE_RECORD = "UPDATE_RECORD"
    end
  end
end

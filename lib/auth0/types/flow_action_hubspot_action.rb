# frozen_string_literal: true

module Auth0
  module Types
    module FlowActionHubspotAction
      extend Auth0::Internal::Types::Enum

      ENROLL_CONTACT = "ENROLL_CONTACT"
      GET_CONTACT = "GET_CONTACT"
      UPSERT_CONTACT = "UPSERT_CONTACT"
    end
  end
end

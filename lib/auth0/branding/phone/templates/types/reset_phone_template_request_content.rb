# frozen_string_literal: true

module Auth0
  module Branding
    module Phone
      module Templates
        module Types
          class ResetPhoneTemplateRequestContent < Internal::Types::Model
            field :id, -> { String }, optional: false, nullable: false
          end
        end
      end
    end
  end
end

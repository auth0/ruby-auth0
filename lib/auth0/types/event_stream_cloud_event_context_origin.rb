# frozen_string_literal: true

module Auth0
  module Types
    # Origin describes the Auth0 or third-party service responsible for triggering
    # the entity change that produced this event.
    class EventStreamCloudEventContextOrigin < Internal::Types::Model
      field :type, -> { Auth0::Types::EventStreamCloudEventContextOriginTypeEnum }, optional: true, nullable: false
    end
  end
end

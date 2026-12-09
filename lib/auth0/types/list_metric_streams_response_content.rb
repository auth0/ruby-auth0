# frozen_string_literal: true

module Auth0
  module Types
    class ListMetricStreamsResponseContent < Internal::Types::Model
      field :metric_streams, -> { Internal::Types::Array[Auth0::Types::MetricStreamResponse] }, optional: true, nullable: false

      field :next_, -> { String }, optional: true, nullable: false, api_name: "next"
    end
  end
end

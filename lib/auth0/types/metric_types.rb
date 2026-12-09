# frozen_string_literal: true

module Auth0
  module Types
    # Metric types
    class MetricTypes < Internal::Types::Model
      field :metric_type, -> { Auth0::Types::MetricStreamMetricTypeEnum }, optional: false, nullable: false
    end
  end
end

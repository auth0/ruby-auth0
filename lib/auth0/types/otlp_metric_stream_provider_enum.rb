# frozen_string_literal: true

module Auth0
  module Types
    module OtlpMetricStreamProviderEnum
      extend Auth0::Internal::Types::Enum

      GRAFANA_CLOUD = "grafana_cloud"
      NEW_RELIC = "new_relic"
      SPLUNK = "splunk"
      PROMETHEUS_OTLP = "prometheus_otlp"
      CUSTOM = "custom"
    end
  end
end

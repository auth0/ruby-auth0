# frozen_string_literal: true

module Auth0
  module Types
    # Configuration specific to an OTLP destination.
    class OtlpMetricStreamConfiguration < Internal::Types::Model
      field :endpoint, -> { String }, optional: false, nullable: false

      field :api_key, -> { String }, optional: false, nullable: false

      field :protocol, -> { Auth0::Types::OtlpProtocolEnum }, optional: true, nullable: false

      field :auth_type, -> { Auth0::Types::OtlpAuthTypeEnum }, optional: true, nullable: false

      field :auth_header_name, -> { String }, optional: true, nullable: false

      field :provider, -> { Auth0::Types::OtlpMetricStreamProviderEnum }, optional: true, nullable: false
    end
  end
end

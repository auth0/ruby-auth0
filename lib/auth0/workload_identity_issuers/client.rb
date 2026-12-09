# frozen_string_literal: true

module Auth0
  module WorkloadIdentityIssuers
    class Client
      # @param client [Auth0::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # List the tenant's workload identity issuers, newest first by <code>created_at</code>. Uses checkpoint
      # pagination: pass the <code>next</code> cursor from a previous response as the <code>from</code> query parameter
      # to retrieve the following page.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String, nil] :from
      # @option params [Integer, nil] :take
      #
      # @example
      #   client.workload_identity_issuers.list(
      #     from: "from",
      #     take: 1
      #   )
      #
      # @return [Auth0::Types::ListWorkloadIdentityIssuersPaginatedResponseContent]
      def list(request_options: {}, **params)
        params = Auth0::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["from"] = params[:from] if params.key?(:from)
        query_params["take"] = params.fetch(:take, 50)

        Auth0::Internal::CursorItemIterator.new(
          cursor_field: :next_,
          item_field: :workload_identity_issuers,
          initial_cursor: query_params["from"]
        ) do |next_cursor|
          query_params["from"] = next_cursor
          request = Auth0::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: "GET",
            path: "workload-identity-issuers",
            query: query_params,
            request_options: request_options
          )
          begin
            response = @client.send(request)
          rescue Net::HTTPRequestTimeout
            raise Auth0::Errors::TimeoutError
          end
          code = response.code.to_i
          if code.between?(200, 299)
            parsed_response = (response.body.to_s.empty? ? nil : Auth0::Types::ListWorkloadIdentityIssuersPaginatedResponseContent.load(response.body))
            [parsed_response, response]
          else
            error_class = Auth0::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code)
          end
        end
      end

      # Create a workload identity issuer for the tenant. A tenant may hold at most 10 issuers, and the
      # <code>issuer</code> URL is unique per tenant, so a duplicate returns <code>409 Conflict</code>.
      #
      # @param request_options [Hash]
      # @param params [Auth0::WorkloadIdentityIssuers::Types::CreateWorkloadIdentityIssuerRequestContent]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.workload_identity_issuers.create(
      #     issuer: "issuer",
      #     jwks_uri: "jwks_uri"
      #   )
      #
      # @return [Auth0::Types::WorkloadIdentityIssuer]
      def create(request_options: {}, **params)
        params = Auth0::Internal::Types::Utils.normalize_keys(params)
        request = Auth0::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "workload-identity-issuers",
          body: Auth0::WorkloadIdentityIssuers::Types::CreateWorkloadIdentityIssuerRequestContent.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Auth0::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Auth0::Types::WorkloadIdentityIssuer.load(response.body))
        else
          error_class = Auth0::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Retrieve a single workload identity issuer by its identifier. Returns <code>404</code> if no issuer with the
      # given ID exists for the tenant.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [Auth0::Types::WorkloadIdentityIssuerID] :issuer_id
      #
      # @example
      #   client.workload_identity_issuers.get(issuer_id: "issuer_id")
      #
      # @return [Auth0::Types::WorkloadIdentityIssuer]
      def get(request_options: {}, **params)
        params = Auth0::Internal::Types::Utils.normalize_keys(params)
        request = Auth0::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "workload-identity-issuers/#{URI.encode_uri_component(params[:issuer_id].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Auth0::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Auth0::Types::WorkloadIdentityIssuer.load(response.body))
        else
          error_class = Auth0::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Delete a workload identity issuer. Idempotent: returns <code>204 No Content</code> whether or not an issuer with
      # the given ID existed. Deleting an issuer that a client is still associated with returns <code>409
      # Conflict</code>.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [Auth0::Types::WorkloadIdentityIssuerID] :issuer_id
      #
      # @example
      #   client.workload_identity_issuers.delete(issuer_id: "issuer_id")
      #
      # @return [untyped]
      def delete(request_options: {}, **params)
        params = Auth0::Internal::Types::Utils.normalize_keys(params)
        request = Auth0::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "DELETE",
          path: "workload-identity-issuers/#{URI.encode_uri_component(params[:issuer_id].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Auth0::Errors::TimeoutError
        end
        code = response.code.to_i
        return if code.between?(200, 299)

        error_class = Auth0::Errors::ResponseError.subclass_for_code(code)
        raise error_class.new(response.body, code: code)
      end

      # Update a workload identity issuer. Omitted top-level fields remain unchanged, and a supplied
      # <code>mappings</code> replaces the stored array. <code>issuer</code> and <code>jwks_uri</code> cannot be
      # cleared.
      #
      # @param request_options [Hash]
      # @param params [Auth0::WorkloadIdentityIssuers::Types::UpdateWorkloadIdentityIssuerRequestContent]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [Auth0::Types::WorkloadIdentityIssuerID] :issuer_id
      #
      # @example
      #   client.workload_identity_issuers.update(issuer_id: "issuer_id")
      #
      # @return [Auth0::Types::WorkloadIdentityIssuer]
      def update(request_options: {}, **params)
        params = Auth0::Internal::Types::Utils.normalize_keys(params)
        request_data = Auth0::WorkloadIdentityIssuers::Types::UpdateWorkloadIdentityIssuerRequestContent.new(params).to_h
        non_body_param_names = %w[issuer_id]
        body = request_data.except(*non_body_param_names)

        request = Auth0::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "PATCH",
          path: "workload-identity-issuers/#{URI.encode_uri_component(params[:issuer_id].to_s)}",
          body: body,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Auth0::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Auth0::Types::WorkloadIdentityIssuer.load(response.body))
        else
          error_class = Auth0::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end
    end
  end
end

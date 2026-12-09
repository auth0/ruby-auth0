# frozen_string_literal: true

module Auth0
  module Roles
    class Client
      # @param client [Auth0::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Retrieve a list of roles. Includes roles created in your tenant and, when `owner_id=auth0` is supplied,
      # Auth0-managed System Roles.
      #
      # **Note**: The returned list does not include standard roles available for tenant members, such as Admin or
      # Support Access.
      #
      # **Note**: When `include_totals=true`, the response may include a `total_is_capped` boolean. When `true`, `total`
      # is a lower bound and the actual number of roles may be greater.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [Integer, nil] :per_page
      # @option params [Integer, nil] :page
      # @option params [Boolean, nil] :include_totals
      # @option params [String, nil] :name_filter
      # @option params [Auth0::Types::RoleTypeEnum, nil] :type
      # @option params [String, nil] :owner_id
      #
      # @example
      #   client.roles.list(
      #     per_page: 1,
      #     page: 1,
      #     include_totals: true,
      #     name_filter: "name_filter",
      #     type: "tenant",
      #     owner_id: "owner_id"
      #   )
      #
      # @return [Auth0::Types::ListRolesOffsetPaginatedResponseContent]
      def list(request_options: {}, **params)
        params = Auth0::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["per_page"] = params.fetch(:per_page, 50)
        query_params["page"] = params.fetch(:page, 0)
        query_params["include_totals"] = params.fetch(:include_totals, true)
        query_params["name_filter"] = params[:name_filter] if params.key?(:name_filter)
        query_params["type"] = params[:type] if params.key?(:type)
        query_params["owner_id"] = params[:owner_id] if params.key?(:owner_id)

        Auth0::Internal::OffsetItemIterator.new(
          initial_page: query_params["page"],
          item_field: :roles,
          has_next_field: nil,
          step: false
        ) do |next_page|
          query_params["page"] = next_page
          request = Auth0::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: "GET",
            path: "roles",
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
            parsed_response = (response.body.to_s.empty? ? nil : Auth0::Types::ListRolesOffsetPaginatedResponseContent.load(response.body))
            [parsed_response, response]
          else
            error_class = Auth0::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code)
          end
        end
      end

      # Create a user role for [Role-Based Access Control](https://auth0.com/docs/manage-users/access-control/rbac).
      #
      # **Note**: New roles are not associated with any permissions by default. To assign existing permissions to your
      # role, review Associate Permissions with a Role. To create new permissions, review Add API Permissions.
      #
      # @param request_options [Hash]
      # @param params [Auth0::Roles::Types::CreateRoleRequestContent]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.roles.create(name: "name")
      #
      # @return [Auth0::Types::CreateRoleResponseContent]
      def create(request_options: {}, **params)
        params = Auth0::Internal::Types::Utils.normalize_keys(params)
        request = Auth0::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "roles",
          body: Auth0::Roles::Types::CreateRoleRequestContent.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Auth0::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Auth0::Types::CreateRoleResponseContent.load(response.body))
        else
          error_class = Auth0::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Retrieve details about a specific [user role](https://auth0.com/docs/manage-users/access-control/rbac) specified
      # by ID.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.roles.get(id: "id")
      #
      # @return [Auth0::Types::GetRoleResponseContent]
      def get(request_options: {}, **params)
        params = Auth0::Internal::Types::Utils.normalize_keys(params)
        request = Auth0::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "roles/#{URI.encode_uri_component(params[:id].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Auth0::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Auth0::Types::GetRoleResponseContent.load(response.body))
        else
          error_class = Auth0::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Delete a specific [user role](https://auth0.com/docs/manage-users/access-control/rbac) from your tenant. Once
      # deleted, it is removed from any user who was previously assigned that role. This action cannot be undone.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.roles.delete(id: "id")
      #
      # @return [untyped]
      def delete(request_options: {}, **params)
        params = Auth0::Internal::Types::Utils.normalize_keys(params)
        request = Auth0::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "DELETE",
          path: "roles/#{URI.encode_uri_component(params[:id].to_s)}",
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

      # Modify the details of a specific [user role](https://auth0.com/docs/manage-users/access-control/rbac) specified
      # by ID.
      #
      # @param request_options [Hash]
      # @param params [Auth0::Roles::Types::UpdateRoleRequestContent]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.roles.update(id: "id")
      #
      # @return [Auth0::Types::UpdateRoleResponseContent]
      def update(request_options: {}, **params)
        params = Auth0::Internal::Types::Utils.normalize_keys(params)
        request_data = Auth0::Roles::Types::UpdateRoleRequestContent.new(params).to_h
        non_body_param_names = %w[id]
        body = request_data.except(*non_body_param_names)

        request = Auth0::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "PATCH",
          path: "roles/#{URI.encode_uri_component(params[:id].to_s)}",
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
          (response.body.to_s.empty? ? nil : Auth0::Types::UpdateRoleResponseContent.load(response.body))
        else
          error_class = Auth0::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # @return [Auth0::Groups::Client]
      def groups
        @groups ||= Auth0::Roles::Groups::Client.new(client: @client)
      end

      # @return [Auth0::Permissions::Client]
      def permissions
        @permissions ||= Auth0::Roles::Permissions::Client.new(client: @client)
      end

      # @return [Auth0::Users::Client]
      def users
        @users ||= Auth0::Roles::Users::Client.new(client: @client)
      end
    end
  end
end

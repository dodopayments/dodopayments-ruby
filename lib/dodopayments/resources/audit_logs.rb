# frozen_string_literal: true

module Dodopayments
  module Resources
    class AuditLogs
      # Gives one entry of the Audit Log, with its bodies and its headers.
      #
      # @overload retrieve(id, request_options: {})
      #
      # @param id [String] The ID of the entry
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::AuditEntry]
      #
      # @see Dodopayments::Models::AuditLogRetrieveParams
      def retrieve(id, params = {})
        @client.request(
          method: :get,
          path: ["audit-logs/%1$s", id],
          model: Dodopayments::AuditEntry,
          options: params[:request_options]
        )
      end

      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::AuditLogListParams} for more details.
      #
      # Gives one page of the Audit Log of the business in the mode of the API key,
      # newest first.
      #
      # @overload list(action: nil, actor_type: nil, actor_user_id: nil, category: nil, created_at_gte: nil, created_at_lte: nil, credential_id: nil, cursor: nil, customer_email: nil, http_method: nil, ip_address: nil, page_size: nil, search: nil, status: nil, surface: nil, request_options: {})
      #
      # @param action [Array<String>] A maximum of 50 values, each with a maximum of 256 characters.
      #
      # @param actor_type [Array<Symbol, Dodopayments::Models::AuditLogListParams::ActorType>] A maximum of 50 values.
      #
      # @param actor_user_id [Array<String>] A maximum of 50 values, each with a maximum of 256 characters.
      #
      # @param category [Array<String>] A maximum of 50 values, each with a maximum of 256 characters.
      #
      # @param created_at_gte [Time] Only the entries at this time or later, in UTC. The default is 30 days before
      #
      # @param created_at_lte [Time] Only the entries at this time or before, in UTC. The default is the current time
      #
      # @param credential_id [Array<String>] A maximum of 50 values, each with a maximum of 256 characters.
      #
      # @param cursor [String] The `next_cursor` value of the page before.
      #
      # @param customer_email [String] Only the entries of the customer with this email. A maximum of 256 characters.
      #
      # @param http_method [Array<String>] For example `POST`. A maximum of 50 values, each with a maximum of 256 character
      #
      # @param ip_address [String] A maximum of 256 characters.
      #
      # @param page_size [Integer] From 1 to 100. The default is 50.
      #
      # @param search [String] An object ID or a request ID, with a maximum of 256 characters.
      #
      # @param status [Array<Symbol, Dodopayments::Models::AuditLogListParams::Status>] A maximum of 50 values.
      #
      # @param surface [Array<Symbol, Dodopayments::Models::AuditLogListParams::Surface>] A maximum of 50 values.
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Internal::ItemsCursorPagination<Dodopayments::Models::AuditEntry>]
      #
      # @see Dodopayments::Models::AuditLogListParams
      def list(params = {})
        parsed, options = Dodopayments::AuditLogListParams.dump_request(params)
        query = Dodopayments::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "audit-logs",
          query: query,
          page: Dodopayments::Internal::ItemsCursorPagination,
          model: Dodopayments::AuditEntry,
          options: options
        )
      end

      # @api private
      #
      # @param client [Dodopayments::Client]
      def initialize(client:)
        @client = client
      end
    end
  end
end

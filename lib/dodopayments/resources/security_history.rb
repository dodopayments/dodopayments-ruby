# frozen_string_literal: true

module Dodopayments
  module Resources
    class SecurityHistory
      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::SecurityHistoryListParams} for more details.
      #
      # Gives one page of the Security History of the business, newest first.
      #
      # @overload list(action: nil, actor_type: nil, actor_user_id: nil, category: nil, created_at_gte: nil, created_at_lte: nil, credential_id: nil, cursor: nil, device_id: nil, ip_address: nil, mode: nil, page_size: nil, surface: nil, request_options: {})
      #
      # @param action [Array<String>] A maximum of 50 values, each with a maximum of 256 characters.
      #
      # @param actor_type [Array<Symbol, Dodopayments::Models::SecurityHistoryListParams::ActorType>] A maximum of 50 values.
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
      # @param device_id [Array<String>] A maximum of 50 values, each with a maximum of 256 characters.
      #
      # @param ip_address [String] A maximum of 256 characters.
      #
      # @param mode [Symbol, Dodopayments::Models::SecurityHistoryListParams::Mode] Only the entries of this mode. With no value, the result has the entries of the
      #
      # @param page_size [Integer] From 1 to 100. The default is 50.
      #
      # @param surface [Array<Symbol, Dodopayments::Models::SecurityHistoryListParams::Surface>] A maximum of 50 values.
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Internal::ItemsCursorPagination<Dodopayments::Models::AuditEntry>]
      #
      # @see Dodopayments::Models::SecurityHistoryListParams
      def list(params = {})
        parsed, options = Dodopayments::SecurityHistoryListParams.dump_request(params)
        query = Dodopayments::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "security-history",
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

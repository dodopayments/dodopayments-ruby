# frozen_string_literal: true

module Dodopayments
  module Resources
    class Refunds
      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::RefundCreateParams} for more details.
      #
      # @overload create(payment_id:, currency: nil, items: nil, metadata: nil, reason: nil, request_options: {})
      #
      # @param payment_id [String] The unique identifier of the payment to be refunded.
      #
      # @param currency [Symbol, Dodopayments::Models::Currency, nil] The currency of every `items[].amount`. It must be the currency the customer pai
      #
      # @param items [Array<Dodopayments::Models::RefundCreateParams::Item>, nil] Partially Refund an Individual Item
      #
      # @param metadata [Hash{Symbol=>String, Float, Boolean}] Additional metadata associated with the refund.
      #
      # @param reason [String, nil] The reason for the refund, if any. Maximum length is 3000 characters. Optional.
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::Refund]
      #
      # @see Dodopayments::Models::RefundCreateParams
      def create(params)
        parsed, options = Dodopayments::RefundCreateParams.dump_request(params)
        @client.request(
          method: :post,
          path: "refunds",
          body: parsed,
          model: Dodopayments::Refund,
          options: options
        )
      end

      # @overload retrieve(refund_id, request_options: {})
      #
      # @param refund_id [String] Refund Id
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::Refund]
      #
      # @see Dodopayments::Models::RefundRetrieveParams
      def retrieve(refund_id, params = {})
        @client.request(
          method: :get,
          path: ["refunds/%1$s", refund_id],
          model: Dodopayments::Refund,
          options: params[:request_options]
        )
      end

      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::RefundListParams} for more details.
      #
      # @overload list(amount_gte: nil, amount_lte: nil, billing_country: nil, created_at_gte: nil, created_at_lte: nil, currency: nil, customer_id: nil, page_number: nil, page_size: nil, q: nil, sort_by: nil, sort_order: nil, status: nil, statuses: nil, subscription_id: nil, request_options: {})
      #
      # @param amount_gte [Integer] Get the refunds with an `amount` that is equal to or more than this value, in th
      #
      # @param amount_lte [Integer] Get the refunds with an `amount` that is equal to or less than this value, in th
      #
      # @param billing_country [Array<Symbol, Dodopayments::Models::RefundListParams::BillingCountry>] Filter by the billing country of the refunded payment. Each refund in the list i
      #
      # @param created_at_gte [Time] Get events after this created time
      #
      # @param created_at_lte [Time] Get events created before this time
      #
      # @param currency [Symbol, Dodopayments::Models::RefundListParams::Currency] Filter by currency
      #
      # @param customer_id [String] Filter by customer_id
      #
      # @param page_number [Integer] Page number default is 0
      #
      # @param page_size [Integer] Page size default is 10 max is 100
      #
      # @param q [String] Find the refunds that contain this text in the refund id, the payment id, or the
      #
      # @param sort_by [Symbol, Dodopayments::Models::RefundListParams::SortBy] The field that sets the order of the list. The default is `created_at`.
      #
      # @param sort_order [Symbol, Dodopayments::Models::RefundListParams::SortOrder] The direction of the sort. The default is `desc`.
      #
      # @param status [Symbol, Dodopayments::Models::RefundListParams::Status] Filter by status
      #
      # @param statuses [Array<Symbol, Dodopayments::Models::RefundListParams::Status>] Filter by more than one status. Each refund in the list has one of these statuse
      #
      # @param subscription_id [String] Filter by subscription id
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Internal::DefaultPageNumberPagination<Dodopayments::Models::RefundListItem>]
      #
      # @see Dodopayments::Models::RefundListParams
      def list(params = {})
        parsed, options = Dodopayments::RefundListParams.dump_request(params)
        query = Dodopayments::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "refunds",
          query: query,
          page: Dodopayments::Internal::DefaultPageNumberPagination,
          model: Dodopayments::RefundListItem,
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

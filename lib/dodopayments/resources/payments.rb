# frozen_string_literal: true

module Dodopayments
  module Resources
    class Payments
      # @deprecated
      #
      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::PaymentCreateParams} for more details.
      #
      # @overload create(billing:, customer:, product_cart:, adaptive_currency_fees_inclusive: nil, allow_upsell: nil, allowed_payment_method_types: nil, billing_currency: nil, customer_business_name: nil, discount_code: nil, discount_codes: nil, force_3ds: nil, metadata: nil, payment_link: nil, payment_method_id: nil, redirect_immediately: nil, require_phone_number: nil, return_url: nil, short_link: nil, show_saved_payment_methods: nil, tax_id: nil, request_options: {})
      #
      # @param billing [Dodopayments::Models::BillingAddress] Billing address details for the payment
      #
      # @param customer [Dodopayments::Models::AttachExistingCustomer, Dodopayments::Models::NewCustomer] Customer information for the payment
      #
      # @param product_cart [Array<Dodopayments::Models::OneTimeProductCartItem>] List of products in the cart. Must contain at least 1 and at most 100 items.
      #
      # @param adaptive_currency_fees_inclusive [Boolean, nil] Whether adaptive currency fees should be included in the price (true) or added o
      #
      # @param allow_upsell [Boolean, nil] If false, the customer gets no upsell offers after this purchase. The offers com
      #
      # @param allowed_payment_method_types [Array<Symbol, Dodopayments::Models::PaymentMethodTypes>, nil] List of payment methods allowed during checkout.
      #
      # @param billing_currency [Symbol, Dodopayments::Models::Currency, nil] Fix the currency in which the end customer is billed.
      #
      # @param customer_business_name [String, nil] Optional business / legal name associated with the tax id. When provided
      #
      # @param discount_code [String, nil] DEPRECATED: Use discount_codes instead. Cannot be used together with discount_co
      #
      # @param discount_codes [Array<String>, nil] Stacked discount codes to apply, in order of application. Max 20.
      #
      # @param force_3ds [Boolean, nil] Override merchant default 3DS behaviour for this payment
      #
      # @param metadata [Hash{Symbol=>String, Float, Boolean}] Additional metadata associated with the payment.
      #
      # @param payment_link [Boolean, nil] Whether to generate a payment link. Defaults to false if not specified.
      #
      # @param payment_method_id [String, nil] Optional payment method ID to use for this payment.
      #
      # @param redirect_immediately [Boolean] If true, redirects the customer immediately after payment completion
      #
      # @param require_phone_number [Boolean] If true, the customer's phone number is required to create this payment.
      #
      # @param return_url [String, nil] Optional URL to redirect the customer after payment.
      #
      # @param short_link [Boolean, nil] If true, returns a shortened payment link.
      #
      # @param show_saved_payment_methods [Boolean] Display saved payment methods of a returning customer
      #
      # @param tax_id [String, nil] Tax ID in case the payment is B2B. If tax id validation fails the payment creati
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::PaymentCreateResponse]
      #
      # @see Dodopayments::Models::PaymentCreateParams
      def create(params)
        parsed, options = Dodopayments::PaymentCreateParams.dump_request(params)
        @client.request(
          method: :post,
          path: "payments",
          body: parsed,
          model: Dodopayments::Models::PaymentCreateResponse,
          options: options
        )
      end

      # @overload retrieve(payment_id, request_options: {})
      #
      # @param payment_id [String] Payment Id
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::Payment]
      #
      # @see Dodopayments::Models::PaymentRetrieveParams
      def retrieve(payment_id, params = {})
        @client.request(
          method: :get,
          path: ["payments/%1$s", payment_id],
          model: Dodopayments::Payment,
          options: params[:request_options]
        )
      end

      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::PaymentListParams} for more details.
      #
      # @overload list(billing_country: nil, brand_id: nil, card_network: nil, created_at_gte: nil, created_at_lte: nil, currency: nil, customer_id: nil, has_dispute: nil, has_refund: nil, page_number: nil, page_size: nil, payment_method_type: nil, product_id: nil, q: nil, sort_by: nil, sort_order: nil, status: nil, statuses: nil, subscription_id: nil, total_amount_gte: nil, total_amount_lte: nil, upsell: nil, upsell_journey_id: nil, request_options: {})
      #
      # @param billing_country [Array<Symbol, Dodopayments::Models::PaymentListParams::BillingCountry>] Filter by the billing country. Each payment in the list has one of these countri
      #
      # @param brand_id [String] filter by Brand id
      #
      # @param card_network [Array<String>] Filter by the card network, for example `Visa` or `Mastercard`. The filter ignor
      #
      # @param created_at_gte [Time] Get events after this created time
      #
      # @param created_at_lte [Time] Get events created before this time
      #
      # @param currency [Symbol, Dodopayments::Models::PaymentListParams::Currency] Filter by currency
      #
      # @param customer_id [String] Filter by customer id
      #
      # @param has_dispute [Boolean] With `true`, the list has only the payments with a minimum of one dispute.
      #
      # @param has_refund [Boolean] With `true`, the list has only the payments with a minimum of one succeeded refu
      #
      # @param page_number [Integer] Page number default is 0. Capped to bound OFFSET-based deep pagination,
      #
      # @param page_size [Integer] Page size default is 10 max is 100
      #
      # @param payment_method_type [Array<String>] Filter by the payment method type, for example `credit`, `apple_pay` or `upi_col
      #
      # @param product_id [String] Filter by product id
      #
      # @param q [String] Find the payments that contain this text in the payment id, the metadata, or the
      #
      # @param sort_by [Symbol, Dodopayments::Models::PaymentListParams::SortBy] The field that sets the order of the list. The default is `created_at`.
      #
      # @param sort_order [Symbol, Dodopayments::Models::PaymentListParams::SortOrder] The direction of the sort. The default is `desc`.
      #
      # @param status [Symbol, Dodopayments::Models::PaymentListParams::Status] Filter by status
      #
      # @param statuses [Array<Symbol, Dodopayments::Models::IntentStatus>] Filter by more than one status. Each payment in the list has one of these status
      #
      # @param subscription_id [String] Filter by subscription id
      #
      # @param total_amount_gte [Integer] Get the payments with a `total_amount` that is equal to or more than this value,
      #
      # @param total_amount_lte [Integer] Get the payments with a `total_amount` that is equal to or less than this value,
      #
      # @param upsell [Boolean] With `true`, the list has only the payments of accepted upsell offers.
      #
      # @param upsell_journey_id [String] Filter by the upsell journey. The list has each payment of its offers, also a fa
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Internal::DefaultPageNumberPagination<Dodopayments::Models::PaymentListResponse>]
      #
      # @see Dodopayments::Models::PaymentListParams
      def list(params = {})
        parsed, options = Dodopayments::PaymentListParams.dump_request(params)
        query = Dodopayments::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "payments",
          query: query,
          page: Dodopayments::Internal::DefaultPageNumberPagination,
          model: Dodopayments::Models::PaymentListResponse,
          options: options
        )
      end

      # @overload cancel(payment_id, request_options: {})
      #
      # @param payment_id [String] Id of the open payment
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::Payment]
      #
      # @see Dodopayments::Models::PaymentCancelParams
      def cancel(payment_id, params = {})
        @client.request(
          method: :post,
          path: ["payments/%1$s/cancel", payment_id],
          model: Dodopayments::Payment,
          options: params[:request_options]
        )
      end

      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::PaymentRetrieveLineItemsParams} for more details.
      #
      # @overload retrieve_line_items(payment_id, currency: nil, request_options: {})
      #
      # @param payment_id [String] Payment Id
      #
      # @param currency [Symbol, Dodopayments::Models::Currency] The currency of the amounts. It must be the currency that the customer paid in.
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::PaymentRetrieveLineItemsResponse]
      #
      # @see Dodopayments::Models::PaymentRetrieveLineItemsParams
      def retrieve_line_items(payment_id, params = {})
        parsed, options = Dodopayments::PaymentRetrieveLineItemsParams.dump_request(params)
        query = Dodopayments::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: ["payments/%1$s/line-items", payment_id],
          query: query,
          model: Dodopayments::Models::PaymentRetrieveLineItemsResponse,
          options: options
        )
      end

      # @overload retrieve_retry_state(payment_id, request_options: {})
      #
      # @param payment_id [String] Id of the failed payment
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::ManualRetryState]
      #
      # @see Dodopayments::Models::PaymentRetrieveRetryStateParams
      def retrieve_retry_state(payment_id, params = {})
        @client.request(
          method: :get,
          path: ["payments/%1$s/retry", payment_id],
          model: Dodopayments::ManualRetryState,
          options: params[:request_options]
        )
      end

      # @overload retry_(payment_id, request_options: {})
      #
      # @param payment_id [String] Id of the failed payment
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::ManualRetry]
      #
      # @see Dodopayments::Models::PaymentRetryParams
      def retry_(payment_id, params = {})
        @client.request(
          method: :post,
          path: ["payments/%1$s/retry", payment_id],
          model: Dodopayments::ManualRetry,
          options: params[:request_options]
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

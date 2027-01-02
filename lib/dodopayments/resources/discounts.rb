# frozen_string_literal: true

module Dodopayments
  module Resources
    class Discounts
      # @return [Dodopayments::Resources::Discounts::Customers]
      attr_reader :customers

      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::DiscountCreateParams} for more details.
      #
      # POST /discounts If `code` is omitted or empty, a random 16-char uppercase code
      # is generated.
      #
      # @overload create(amount:, type:, code: nil, currency_options: nil, customer_eligibility: nil, expires_at: nil, metadata: nil, name: nil, per_customer_usage_limit: nil, preserve_on_plan_change: nil, restricted_to: nil, starts_at: nil, subscription_cycles: nil, usage_limit: nil, request_options: {})
      #
      # @param amount [Integer] The discount amount in **basis points** (e.g. `540` means `5.4%`, `10000` means
      #
      # @param type [Symbol, Dodopayments::Models::DiscountType] The discount type: `percentage` or `flat` (`flat_per_unit` stays blocked).
      #
      # @param code [String, nil] Optionally supply a code (will be uppercased).
      #
      # @param currency_options [Array<Dodopayments::Models::DiscountCreateParams::CurrencyOption>, nil] Per-currency options (flat deduction / percentage cap + minimum subtotal).
      #
      # @param customer_eligibility [Symbol, Dodopayments::Models::DiscountCreateParams::CustomerEligibility, nil] Who may redeem this discount code. Defaults to `any` (unrestricted).
      #
      # @param expires_at [Time, nil] When the discount expires, if ever.
      #
      # @param metadata [Hash{Symbol=>String, Float, Boolean}] Additional metadata for the discount
      #
      # @param name [String, nil]
      #
      # @param per_customer_usage_limit [Integer, nil] Maximum number of times a single customer may redeem this discount.
      #
      # @param preserve_on_plan_change [Boolean] Whether this discount should be preserved when a subscription changes plans.
      #
      # @param restricted_to [Array<String>, nil] The product IDs and the add-on IDs that the code covers. An ID that starts with
      #
      # @param starts_at [Time, nil] When the discount becomes active, if scheduled for the future.
      #
      # @param subscription_cycles [Integer, nil] Number of subscription billing cycles this discount is valid for.
      #
      # @param usage_limit [Integer, nil] How many times this discount can be used (if any).
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::Discount]
      #
      # @see Dodopayments::Models::DiscountCreateParams
      def create(params)
        parsed, options = Dodopayments::DiscountCreateParams.dump_request(params)
        @client.request(
          method: :post,
          path: "discounts",
          body: parsed,
          model: Dodopayments::Discount,
          options: options
        )
      end

      # GET /discounts/{discount_id}
      #
      # @overload retrieve(discount_id, request_options: {})
      #
      # @param discount_id [String] Discount Id
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::Discount]
      #
      # @see Dodopayments::Models::DiscountRetrieveParams
      def retrieve(discount_id, params = {})
        @client.request(
          method: :get,
          path: ["discounts/%1$s", discount_id],
          model: Dodopayments::Discount,
          options: params[:request_options]
        )
      end

      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::DiscountUpdateParams} for more details.
      #
      # PATCH /discounts/{discount_id}
      #
      # @overload update(discount_id, amount: nil, code: nil, currency_options: nil, customer_eligibility: nil, expires_at: nil, metadata: nil, name: nil, per_customer_usage_limit: nil, preserve_on_plan_change: nil, restricted_to: nil, starts_at: nil, subscription_cycles: nil, type: nil, usage_limit: nil, request_options: {})
      #
      # @param discount_id [String] Discount Id
      #
      # @param amount [Integer, nil] If present, update the discount amount in **basis points** (e.g., `540` = `5.4%`
      #
      # @param code [String, nil] If present, update the discount code (uppercase).
      #
      # @param currency_options [Array<Dodopayments::Models::DiscountUpdateParams::CurrencyOption>, nil] If present, fully replaces the discount's currency options (replace-set
      #
      # @param customer_eligibility [Symbol, Dodopayments::Models::DiscountUpdateParams::CustomerEligibility, nil] If present, update who may redeem this discount. Plain field (not
      #
      # @param expires_at [Time, nil]
      #
      # @param metadata [Hash{Symbol=>String, Float, Boolean}, nil] Additional metadata for the discount
      #
      # @param name [String, nil]
      #
      # @param per_customer_usage_limit [Integer, nil] If present, update the per-customer usage limit (double-option: send
      #
      # @param preserve_on_plan_change [Boolean, nil] Whether this discount should be preserved when a subscription changes plans.
      #
      # @param restricted_to [Array<String>, nil] If present, replaces the full list with these product IDs and add-on IDs. Omit i
      #
      # @param starts_at [Time, nil] If present, update `starts_at` (double-option: send `null` to clear it).
      #
      # @param subscription_cycles [Integer, nil] Number of subscription billing cycles this discount is valid for.
      #
      # @param type [Symbol, Dodopayments::Models::DiscountType, nil] If present, update the discount type (`percentage` or `flat`).
      #
      # @param usage_limit [Integer, nil]
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::Discount]
      #
      # @see Dodopayments::Models::DiscountUpdateParams
      def update(discount_id, params = {})
        parsed, options = Dodopayments::DiscountUpdateParams.dump_request(params)
        @client.request(
          method: :patch,
          path: ["discounts/%1$s", discount_id],
          body: parsed,
          model: Dodopayments::Discount,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::DiscountListParams} for more details.
      #
      # GET /discounts
      #
      # @overload list(active: nil, code: nil, discount_type: nil, page_number: nil, page_size: nil, product_id: nil, request_options: {})
      #
      # @param active [Boolean] Filter by active status. `true` = currently redeemable (started, not
      #
      # @param code [String] Filter by discount code (partial match, case-insensitive)
      #
      # @param discount_type [Symbol, Dodopayments::Models::DiscountType] Filter by discount type
      #
      # @param page_number [Integer] Page number (default = 0).
      #
      # @param page_size [Integer] Page size (default = 10, max = 100).
      #
      # @param product_id [String] Filter by restriction: only the discounts that list this product ID or add-on ID
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Internal::DefaultPageNumberPagination<Dodopayments::Models::Discount>]
      #
      # @see Dodopayments::Models::DiscountListParams
      def list(params = {})
        parsed, options = Dodopayments::DiscountListParams.dump_request(params)
        query = Dodopayments::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "discounts",
          query: query,
          page: Dodopayments::Internal::DefaultPageNumberPagination,
          model: Dodopayments::Discount,
          options: options
        )
      end

      # DELETE /discounts/{discount_id}
      #
      # @overload delete(discount_id, request_options: {})
      #
      # @param discount_id [String] Discount Id
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [nil]
      #
      # @see Dodopayments::Models::DiscountDeleteParams
      def delete(discount_id, params = {})
        @client.request(
          method: :delete,
          path: ["discounts/%1$s", discount_id],
          model: NilClass,
          options: params[:request_options]
        )
      end

      # Validate and fetch a discount by its code name (e.g., "SAVE20"). This allows
      # real-time validation directly against the API using the human-readable discount
      # code instead of requiring the internal discount_id.
      #
      # @overload retrieve_by_code(code, request_options: {})
      #
      # @param code [String] The discount code (e.g., 'SAVE20')
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::Discount]
      #
      # @see Dodopayments::Models::DiscountRetrieveByCodeParams
      def retrieve_by_code(code, params = {})
        @client.request(
          method: :get,
          path: ["discounts/code/%1$s", code],
          model: Dodopayments::Discount,
          options: params[:request_options]
        )
      end

      # GET /discounts/{discount_id}/reservations
      #
      # @overload retrieve_reservations(discount_id, request_options: {})
      #
      # @param discount_id [String] Discount Id
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::DiscountRetrieveReservationsResponse]
      #
      # @see Dodopayments::Models::DiscountRetrieveReservationsParams
      def retrieve_reservations(discount_id, params = {})
        @client.request(
          method: :get,
          path: ["discounts/%1$s/reservations", discount_id],
          model: Dodopayments::Models::DiscountRetrieveReservationsResponse,
          options: params[:request_options]
        )
      end

      # @api private
      #
      # @param client [Dodopayments::Client]
      def initialize(client:)
        @client = client
        @customers = Dodopayments::Resources::Discounts::Customers.new(client: client)
      end
    end
  end
end

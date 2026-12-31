# frozen_string_literal: true

module Dodopayments
  module Resources
    class Subscriptions
      # @deprecated
      #
      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::SubscriptionCreateParams} for more details.
      #
      # @overload create(billing:, customer:, product_id:, quantity:, addons: nil, allow_upsell: nil, allowed_payment_method_types: nil, billing_currency: nil, customer_business_name: nil, discount_code: nil, discount_codes: nil, force_3ds: nil, mandate_min_amount_inr_paise: nil, metadata: nil, on_demand: nil, one_time_product_cart: nil, payment_link: nil, payment_method_id: nil, redirect_immediately: nil, require_phone_number: nil, return_url: nil, short_link: nil, show_saved_payment_methods: nil, tax_id: nil, trial_period_days: nil, request_options: {})
      #
      # @param billing [Dodopayments::Models::BillingAddress] Billing address information for the subscription
      #
      # @param customer [Dodopayments::Models::AttachExistingCustomer, Dodopayments::Models::NewCustomer] Customer details for the subscription
      #
      # @param product_id [String] Unique identifier of the product to subscribe to
      #
      # @param quantity [Integer] Number of units to subscribe for. Must be at least 1.
      #
      # @param addons [Array<Dodopayments::Models::AttachAddon>, nil] Attach addons to this subscription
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
      # @param force_3ds [Boolean, nil] Override merchant default 3DS behaviour for this subscription
      #
      # @param mandate_min_amount_inr_paise [Integer, nil] Override the merchant-level mandate floor (in INR paise) for INR
      #
      # @param metadata [Hash{Symbol=>String, Float, Boolean}] Additional metadata for the subscription
      #
      # @param on_demand [Dodopayments::Models::OnDemandSubscription, nil]
      #
      # @param one_time_product_cart [Array<Dodopayments::Models::OneTimeProductCartItem>, nil] List of one time products that will be bundled with the first payment for this s
      #
      # @param payment_link [Boolean, nil] If true, generates a payment link.
      #
      # @param payment_method_id [String, nil] Optional payment method ID to use for this subscription.
      #
      # @param redirect_immediately [Boolean] If true, redirects the customer immediately after payment completion
      #
      # @param require_phone_number [Boolean] If true, the customer's phone number is required to create this subscription.
      #
      # @param return_url [String, nil] Optional URL to redirect after successful subscription creation
      #
      # @param short_link [Boolean, nil] If true, returns a shortened payment link.
      #
      # @param show_saved_payment_methods [Boolean] Display saved payment methods of a returning customer
      #
      # @param tax_id [String, nil] Tax ID in case the payment is B2B. If tax id validation fails the payment creati
      #
      # @param trial_period_days [Integer, nil] Optional trial period in days
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::SubscriptionCreateResponse]
      #
      # @see Dodopayments::Models::SubscriptionCreateParams
      def create(params)
        parsed, options = Dodopayments::SubscriptionCreateParams.dump_request(params)
        @client.request(
          method: :post,
          path: "subscriptions",
          body: parsed,
          model: Dodopayments::Models::SubscriptionCreateResponse,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::SubscriptionRetrieveParams} for more details.
      #
      # @overload retrieve(subscription_id, locale: nil, request_options: {})
      #
      # @param subscription_id [String] Subscription Id
      #
      # @param locale [String] Shows the translated name, description and unit of the catalog entities in this
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::Subscription]
      #
      # @see Dodopayments::Models::SubscriptionRetrieveParams
      def retrieve(subscription_id, params = {})
        parsed, options = Dodopayments::SubscriptionRetrieveParams.dump_request(params)
        query = Dodopayments::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: ["subscriptions/%1$s", subscription_id],
          query: query,
          model: Dodopayments::Subscription,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::SubscriptionUpdateParams} for more details.
      #
      # @overload update(subscription_id, billing: nil, cancel_at_next_billing_date: nil, cancel_reason: nil, cancellation_comment: nil, cancellation_feedback: nil, credit_entitlement_cart: nil, customer_business_name: nil, customer_name: nil, disable_on_demand: nil, metadata: nil, next_billing_date: nil, pause: nil, pause_at_next_billing_date: nil, resumes_at: nil, status: nil, subscription_period_count: nil, subscription_period_interval: nil, tax_id: nil, usage_threshold_amount: nil, usage_threshold_failure_action: nil, request_options: {})
      #
      # @param subscription_id [String] Subscription Id
      #
      # @param billing [Dodopayments::Models::BillingAddress, nil]
      #
      # @param cancel_at_next_billing_date [Boolean, nil] When set, the subscription will remain active until the end of billing period
      #
      # @param cancel_reason [Symbol, Dodopayments::Models::SubscriptionUpdateParams::CancelReason, nil]
      #
      # @param cancellation_comment [String, nil] Free-text cancellation comment (only valid when cancelling or scheduling cancell
      #
      # @param cancellation_feedback [Symbol, Dodopayments::Models::CancellationFeedback, nil] Customer-supplied churn reason (only valid when cancelling or scheduling cancell
      #
      # @param credit_entitlement_cart [Array<Dodopayments::Models::SubscriptionUpdateParams::CreditEntitlementCart>, nil] Update credit entitlement cart settings
      #
      # @param customer_business_name [String, nil] Optional business / legal name associated with the tax id. When provided
      #
      # @param customer_name [String, nil]
      #
      # @param disable_on_demand [Dodopayments::Models::SubscriptionUpdateParams::DisableOnDemand, nil]
      #
      # @param metadata [Hash{Symbol=>String, Float, Boolean}, nil] Arbitrary key-value metadata. Values can be string, integer, number, or boolean.
      #
      # @param next_billing_date [Time, nil]
      #
      # @param pause [Boolean, nil] Removed. Use `status: paused` to pause and `status: active` to resume.
      #
      # @param pause_at_next_billing_date [Boolean, nil] `true` pauses the subscription at `next_billing_date`, the end of the paid perio
      #
      # @param resumes_at [Time, nil] The date of the automatic resume. On the resume date, the subscription becomes
      #
      # @param status [Symbol, Dodopayments::Models::SubscriptionStatus, nil] Set to `cancelled` to cancel the subscription. See `cancel_reason`,
      #
      # @param subscription_period_count [Integer, nil] New number of `subscription_period_interval` units the subscription
      #
      # @param subscription_period_interval [Symbol, Dodopayments::Models::TimeInterval, nil] New interval unit for the subscription period. When changing the period,
      #
      # @param tax_id [String, nil]
      #
      # @param usage_threshold_amount [Integer, nil] When the unbilled usage reaches this amount, Dodo Payments charges the unbilled
      #
      # @param usage_threshold_failure_action [Symbol, Dodopayments::Models::UsageThresholdFailureAction, nil] The subscription status after a failed threshold payment. The subscription must
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::Subscription]
      #
      # @see Dodopayments::Models::SubscriptionUpdateParams
      def update(subscription_id, params = {})
        parsed, options = Dodopayments::SubscriptionUpdateParams.dump_request(params)
        @client.request(
          method: :patch,
          path: ["subscriptions/%1$s", subscription_id],
          body: parsed,
          model: Dodopayments::Subscription,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::SubscriptionListParams} for more details.
      #
      # @overload list(billing_country: nil, brand_id: nil, cancel_at_next_billing_date: nil, created_at_gte: nil, created_at_lte: nil, currency: nil, customer_id: nil, locale: nil, next_billing_date_gte: nil, next_billing_date_lte: nil, page_number: nil, page_size: nil, payment_frequency_interval: nil, product_id: nil, q: nil, recurring_pre_tax_amount_gte: nil, recurring_pre_tax_amount_lte: nil, sort_by: nil, sort_order: nil, status: nil, statuses: nil, request_options: {})
      #
      # @param billing_country [Array<Symbol, Dodopayments::Models::SubscriptionListParams::BillingCountry>] Filter by the billing country. Each subscription in the list has one of these co
      #
      # @param brand_id [String] filter by Brand id
      #
      # @param cancel_at_next_billing_date [Boolean] Filter by cancel_at_next_billing_date (subscriptions scheduled for cancellation)
      #
      # @param created_at_gte [Time] Get events after this created time
      #
      # @param created_at_lte [Time] Get events created before this time
      #
      # @param currency [Symbol, Dodopayments::Models::SubscriptionListParams::Currency] Filter by currency
      #
      # @param customer_id [String] Filter by customer id
      #
      # @param locale [String] Shows the translated name, description and unit of the catalog entities in this
      #
      # @param next_billing_date_gte [Time] Get the subscriptions with a next billing date at or after this time
      #
      # @param next_billing_date_lte [Time] Get the subscriptions with a next billing date at or before this time
      #
      # @param page_number [Integer] Page number default is 0
      #
      # @param page_size [Integer] Page size default is 10 max is 100
      #
      # @param payment_frequency_interval [Array<Symbol, Dodopayments::Models::SubscriptionListParams::PaymentFrequencyInterval>] Filter by the payment interval, for example `Month` or `Year`. Each subscription
      #
      # @param product_id [String] Filter by product id
      #
      # @param q [String] Find the subscriptions that contain this text in the subscription id, the metada
      #
      # @param recurring_pre_tax_amount_gte [Integer] Get the subscriptions with a `recurring_pre_tax_amount` that is equal to or more
      #
      # @param recurring_pre_tax_amount_lte [Integer] Get the subscriptions with a `recurring_pre_tax_amount` that is equal to or less
      #
      # @param sort_by [Symbol, Dodopayments::Models::SubscriptionListParams::SortBy] The field that sets the order of the list. The default is `created_at`.
      #
      # @param sort_order [Symbol, Dodopayments::Models::SubscriptionListParams::SortOrder] The direction of the sort. The default is `desc`.
      #
      # @param status [Symbol, Dodopayments::Models::SubscriptionListParams::Status] Filter by status
      #
      # @param statuses [Array<Symbol, Dodopayments::Models::SubscriptionStatus>] Filter by more than one status. Each subscription in the list has one of these
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Internal::DefaultPageNumberPagination<Dodopayments::Models::SubscriptionListResponse>]
      #
      # @see Dodopayments::Models::SubscriptionListParams
      def list(params = {})
        parsed, options = Dodopayments::SubscriptionListParams.dump_request(params)
        query = Dodopayments::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "subscriptions",
          query: query,
          page: Dodopayments::Internal::DefaultPageNumberPagination,
          model: Dodopayments::Models::SubscriptionListResponse,
          options: options
        )
      end

      # @overload cancel_change_plan(subscription_id, request_options: {})
      #
      # @param subscription_id [String] Subscription Id
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [nil]
      #
      # @see Dodopayments::Models::SubscriptionCancelChangePlanParams
      def cancel_change_plan(subscription_id, params = {})
        @client.request(
          method: :delete,
          path: ["subscriptions/%1$s/change-plan/scheduled", subscription_id],
          model: NilClass,
          options: params[:request_options]
        )
      end

      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::SubscriptionChangePlanParams} for more details.
      #
      # @overload change_plan(subscription_id, product_id:, proration_billing_mode:, quantity:, adaptive_currency_fees_inclusive: nil, addons: nil, cancel_older_payment_link: nil, cancel_scheduled_change_plan: nil, collect_via_payment_link: nil, credit: nil, discount_code: nil, discount_codes: nil, effective_at: nil, invoice: nil, metadata: nil, on_payment_failure: nil, return_url: nil, request_options: {})
      #
      # @param subscription_id [String] Subscription Id
      #
      # @param product_id [String] Unique identifier of the product to subscribe to
      #
      # @param proration_billing_mode [Symbol, Dodopayments::Models::UpdateSubscriptionPlanReq::ProrationBillingMode] Proration Billing Mode
      #
      # @param quantity [Integer] Number of units to subscribe for. Must be at least 1.
      #
      # @param adaptive_currency_fees_inclusive [Boolean, nil] Whether adaptive currency fees should be included in the price (true) or added o
      #
      # @param addons [Array<Dodopayments::Models::AttachAddon>, nil] Addons for the new plan.
      #
      # @param cancel_older_payment_link [Boolean] Cancel the payment link of a pending plan change, so that this change
      #
      # @param cancel_scheduled_change_plan [Boolean] Replace a scheduled plan change with this one.
      #
      # @param collect_via_payment_link [Boolean] Collect the plan-change amount with a payment link. The customer then
      #
      # @param credit [Symbol, Dodopayments::Models::UpdateSubscriptionPlanReq::Credit, nil] Where a downgrade credit goes. Only invoice-led subscriptions read it.
      #
      # @param discount_code [String, nil] DEPRECATED: Use discount_codes instead. Cannot be used together with discount_co
      #
      # @param discount_codes [Array<String>, nil] Stacked discount codes to apply to the new plan. Max 20.
      #
      # @param effective_at [Symbol, Dodopayments::Models::UpdateSubscriptionPlanReq::EffectiveAt] When to apply the plan change.
      #
      # @param invoice [Dodopayments::Models::UpdateSubscriptionPlanReq::Invoice, nil] The invoice of a plan change billed now. Only invoice-led subscriptions read it.
      #
      # @param metadata [Hash{Symbol=>String, Float, Boolean}, nil] Metadata for the payment. If not passed, the metadata of the subscription will b
      #
      # @param on_payment_failure [Symbol, Dodopayments::Models::UpdateSubscriptionPlanReq::OnPaymentFailure, nil] Controls behavior when the plan change payment fails.
      #
      # @param return_url [String, nil] The URL that receives the customer after they pay the payment link.
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::SubscriptionChangePlanResponse]
      #
      # @see Dodopayments::Models::SubscriptionChangePlanParams
      def change_plan(subscription_id, params)
        parsed, options = Dodopayments::SubscriptionChangePlanParams.dump_request(params)
        @client.request(
          method: :post,
          path: ["subscriptions/%1$s/change-plan", subscription_id],
          body: parsed,
          model: Dodopayments::Models::SubscriptionChangePlanResponse,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::SubscriptionChargeParams} for more details.
      #
      # @overload charge(subscription_id, product_price:, adaptive_currency_fees_inclusive: nil, customer_balance_config: nil, metadata: nil, product_currency: nil, product_description: nil, request_options: {})
      #
      # @param subscription_id [String] Subscription Id
      #
      # @param product_price [Integer] The product price. Represented in the lowest denomination of the currency (e.g.,
      #
      # @param adaptive_currency_fees_inclusive [Boolean, nil] Whether adaptive currency fees should be included in the product_price (true) or
      #
      # @param customer_balance_config [Dodopayments::Models::SubscriptionChargeParams::CustomerBalanceConfig, nil] Specify how customer balance is used for the payment
      #
      # @param metadata [Hash{Symbol=>String, Float, Boolean}, nil] Metadata for the payment. If not passed, the metadata of the subscription will b
      #
      # @param product_currency [Symbol, Dodopayments::Models::Currency, nil] Optional currency of the product price. If not specified, defaults to the curren
      #
      # @param product_description [String, nil] Optional product description override for billing and line items.
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::SubscriptionChargeResponse]
      #
      # @see Dodopayments::Models::SubscriptionChargeParams
      def charge(subscription_id, params)
        parsed, options = Dodopayments::SubscriptionChargeParams.dump_request(params)
        @client.request(
          method: :post,
          path: ["subscriptions/%1$s/charge", subscription_id],
          body: parsed,
          model: Dodopayments::Models::SubscriptionChargeResponse,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::SubscriptionPreviewChangePlanParams} for more details.
      #
      # @overload preview_change_plan(subscription_id, product_id:, proration_billing_mode:, quantity:, adaptive_currency_fees_inclusive: nil, addons: nil, cancel_older_payment_link: nil, cancel_scheduled_change_plan: nil, collect_via_payment_link: nil, credit: nil, discount_code: nil, discount_codes: nil, effective_at: nil, invoice: nil, metadata: nil, on_payment_failure: nil, return_url: nil, request_options: {})
      #
      # @param subscription_id [String] Subscription Id
      #
      # @param product_id [String] Unique identifier of the product to subscribe to
      #
      # @param proration_billing_mode [Symbol, Dodopayments::Models::UpdateSubscriptionPlanReq::ProrationBillingMode] Proration Billing Mode
      #
      # @param quantity [Integer] Number of units to subscribe for. Must be at least 1.
      #
      # @param adaptive_currency_fees_inclusive [Boolean, nil] Whether adaptive currency fees should be included in the price (true) or added o
      #
      # @param addons [Array<Dodopayments::Models::AttachAddon>, nil] Addons for the new plan.
      #
      # @param cancel_older_payment_link [Boolean] Cancel the payment link of a pending plan change, so that this change
      #
      # @param cancel_scheduled_change_plan [Boolean] Replace a scheduled plan change with this one.
      #
      # @param collect_via_payment_link [Boolean] Collect the plan-change amount with a payment link. The customer then
      #
      # @param credit [Symbol, Dodopayments::Models::UpdateSubscriptionPlanReq::Credit, nil] Where a downgrade credit goes. Only invoice-led subscriptions read it.
      #
      # @param discount_code [String, nil] DEPRECATED: Use discount_codes instead. Cannot be used together with discount_co
      #
      # @param discount_codes [Array<String>, nil] Stacked discount codes to apply to the new plan. Max 20.
      #
      # @param effective_at [Symbol, Dodopayments::Models::UpdateSubscriptionPlanReq::EffectiveAt] When to apply the plan change.
      #
      # @param invoice [Dodopayments::Models::UpdateSubscriptionPlanReq::Invoice, nil] The invoice of a plan change billed now. Only invoice-led subscriptions read it.
      #
      # @param metadata [Hash{Symbol=>String, Float, Boolean}, nil] Metadata for the payment. If not passed, the metadata of the subscription will b
      #
      # @param on_payment_failure [Symbol, Dodopayments::Models::UpdateSubscriptionPlanReq::OnPaymentFailure, nil] Controls behavior when the plan change payment fails.
      #
      # @param return_url [String, nil] The URL that receives the customer after they pay the payment link.
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::SubscriptionPreviewChangePlanResponse]
      #
      # @see Dodopayments::Models::SubscriptionPreviewChangePlanParams
      def preview_change_plan(subscription_id, params)
        parsed, options = Dodopayments::SubscriptionPreviewChangePlanParams.dump_request(params)
        @client.request(
          method: :post,
          path: ["subscriptions/%1$s/change-plan/preview", subscription_id],
          body: parsed,
          model: Dodopayments::Models::SubscriptionPreviewChangePlanResponse,
          options: options
        )
      end

      # @overload retrieve_credit_usage(subscription_id, request_options: {})
      #
      # @param subscription_id [String] Subscription ID
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::SubscriptionRetrieveCreditUsageResponse]
      #
      # @see Dodopayments::Models::SubscriptionRetrieveCreditUsageParams
      def retrieve_credit_usage(subscription_id, params = {})
        @client.request(
          method: :get,
          path: ["subscriptions/%1$s/credit-usage", subscription_id],
          model: Dodopayments::Models::SubscriptionRetrieveCreditUsageResponse,
          options: params[:request_options]
        )
      end

      # Prices the next cycle invoice of an invoice-led subscription. The invoice ID in
      # the response is not stored, so the response has no allowed actions and no
      # editable fields.
      #
      # @overload retrieve_upcoming_invoice(subscription_id, request_options: {})
      #
      # @param subscription_id [String] Subscription ID
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::Invoice]
      #
      # @see Dodopayments::Models::SubscriptionRetrieveUpcomingInvoiceParams
      def retrieve_upcoming_invoice(subscription_id, params = {})
        @client.request(
          method: :get,
          path: ["subscriptions/%1$s/upcoming-invoice", subscription_id],
          model: Dodopayments::Invoice,
          options: params[:request_options]
        )
      end

      # Get detailed usage history for a subscription that includes usage-based billing
      # (metered components). This endpoint provides insights into customer usage
      # patterns and billing calculations over time.
      #
      # ## What You'll Get:
      #
      # - **Billing periods**: Each item represents a billing cycle with start and end
      #   dates
      # - **Meter usage**: Detailed breakdown of usage for each meter configured on the
      #   subscription
      # - **Usage calculations**: Total units consumed, free threshold units, and
      #   chargeable units
      # - **Historical tracking**: Complete audit trail of usage-based charges
      #
      # ## Use Cases:
      #
      # - **Customer support**: Investigate billing questions and usage discrepancies
      # - **Usage analytics**: Analyze customer consumption patterns over time
      # - **Billing transparency**: Provide customers with detailed usage breakdowns
      # - **Revenue optimization**: Identify usage trends to optimize pricing strategies
      #
      # ## Filtering Options:
      #
      # - **Date range filtering**: Get usage history for specific time periods
      # - **Meter-specific filtering**: Focus on usage for a particular meter
      # - **Pagination**: Navigate through large usage histories efficiently
      #
      # ## Important Notes:
      #
      # - Only returns data for subscriptions with usage-based (metered) components
      # - Usage history is organized by billing periods (subscription cycles)
      # - Free threshold units are calculated and displayed separately from chargeable
      #   units
      # - Historical data is preserved even if meter configurations change
      #
      # ## Example Query Patterns:
      #
      # - Get last 3 months:
      #   `?start_date=2024-01-01T00:00:00Z&end_date=2024-03-31T23:59:59Z`
      # - Filter by meter: `?meter_id=mtr_api_requests`
      # - Paginate results: `?page_size=20&page_number=1`
      # - Recent usage: `?start_date=2024-03-01T00:00:00Z` (from March 1st to now)
      #
      # @overload retrieve_usage_history(subscription_id, end_date: nil, meter_id: nil, page_number: nil, page_size: nil, start_date: nil, request_options: {})
      #
      # @param subscription_id [String] Unique subscription identifier
      #
      # @param end_date [Time, nil] Filter by end date (inclusive)
      #
      # @param meter_id [String, nil] Filter by specific meter ID
      #
      # @param page_number [Integer, nil] Page number (default: 0)
      #
      # @param page_size [Integer, nil] Page size (default: 10, max: 100)
      #
      # @param start_date [Time, nil] Filter by start date (inclusive)
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Internal::DefaultPageNumberPagination<Dodopayments::Models::SubscriptionRetrieveUsageHistoryResponse>]
      #
      # @see Dodopayments::Models::SubscriptionRetrieveUsageHistoryParams
      def retrieve_usage_history(subscription_id, params = {})
        parsed, options = Dodopayments::SubscriptionRetrieveUsageHistoryParams.dump_request(params)
        query = Dodopayments::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: ["subscriptions/%1$s/usage-history", subscription_id],
          query: query,
          page: Dodopayments::Internal::DefaultPageNumberPagination,
          model: Dodopayments::Models::SubscriptionRetrieveUsageHistoryResponse,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::SubscriptionStartTrialParams} for more details.
      #
      # Creates an invoice-led subscription and a first invoice for the trial. A free
      # trial gets a paid $0 invoice. A paid trial gets an open invoice for the trial
      # fee, and the subscription starts when the customer pays it. The first invoice
      # after the trial bills the full price at `trial_ends_at`.
      #
      # @overload start_trial(collection_method:, currency:, customer_id:, product_id:, billing_address: nil, payment_method_id: nil, payment_terms: nil, quantity: nil, review_required: nil, tax_id: nil, trial_period_days: nil, idempotency_key: nil, request_options: {})
      #
      # @param collection_method [Symbol, Dodopayments::Models::CollectionMethod] Body param
      #
      # @param currency [Symbol, Dodopayments::Models::Currency] Body param
      #
      # @param customer_id [String] Body param
      #
      # @param product_id [String] Body param: A recurring product.
      #
      # @param billing_address [Dodopayments::Models::SubscriptionStartTrialParams::BillingAddress, nil] Body param: The billing address of an invoice request.
      #
      # @param payment_method_id [String, nil] Body param: A saved card of the customer. Automatic charge needs it.
      #
      # @param payment_terms [Dodopayments::Models::SubscriptionStartTrialParams::PaymentTerms::DueOnReceipt, Dodopayments::Models::SubscriptionStartTrialParams::PaymentTerms::Net, nil] Body param: The terms of the trial fee invoice and of the invoices after the tri
      #
      # @param quantity [Integer] Body param
      #
      # @param review_required [Boolean] Body param: `true` keeps each renewal draft for review before it finalises.
      #
      # @param tax_id [String, nil] Body param
      #
      # @param trial_period_days [Integer, nil] Body param: 1 to 730 days. When this is not set, the product trial applies and t
      #
      # @param idempotency_key [String] Header param: A key of 1 to 255 characters. A repeat with the same key returns t
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::SubscriptionStartTrialResponse]
      #
      # @see Dodopayments::Models::SubscriptionStartTrialParams
      def start_trial(params)
        parsed, options = Dodopayments::SubscriptionStartTrialParams.dump_request(params)
        header_params = {idempotency_key: "idempotency-key"}
        @client.request(
          method: :post,
          path: "billing/subscriptions",
          headers: parsed.slice(*header_params.keys).transform_keys(header_params),
          body: parsed.except(*header_params.keys),
          model: Dodopayments::Models::SubscriptionStartTrialResponse,
          options: options
        )
      end

      # For an invoice-led subscription, billing charges the open invoices after the
      # change, so the response has no payment.
      #
      # @overload update_payment_method(subscription_id, payment_method:, request_options: {})
      #
      # @param subscription_id [String] Subscription Id
      #
      # @param payment_method [Dodopayments::Models::SubscriptionUpdatePaymentMethodParams::PaymentMethod::New, Dodopayments::Models::SubscriptionUpdatePaymentMethodParams::PaymentMethod::Existing]
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::SubscriptionUpdatePaymentMethodResponse]
      #
      # @see Dodopayments::Models::SubscriptionUpdatePaymentMethodParams
      def update_payment_method(subscription_id, params)
        parsed, options = Dodopayments::SubscriptionUpdatePaymentMethodParams.dump_request(params)
        @client.request(
          method: :post,
          path: ["subscriptions/%1$s/update-payment-method", subscription_id],
          body: parsed[:payment_method],
          model: Dodopayments::Models::SubscriptionUpdatePaymentMethodResponse,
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

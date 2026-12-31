# typed: strong

module Dodopayments
  module Resources
    class Subscriptions
      sig do
        params(
          billing: Dodopayments::BillingAddress::OrHash,
          customer:
            T.any(
              Dodopayments::AttachExistingCustomer::OrHash,
              Dodopayments::NewCustomer::OrHash
            ),
          product_id: String,
          quantity: Integer,
          addons: T.nilable(T::Array[Dodopayments::AttachAddon::OrHash]),
          allowed_payment_method_types:
            T.nilable(T::Array[Dodopayments::PaymentMethodTypes::OrSymbol]),
          billing_currency: T.nilable(Dodopayments::Currency::OrSymbol),
          customer_business_name: T.nilable(String),
          discount_code: T.nilable(String),
          discount_codes: T.nilable(T::Array[String]),
          force_3ds: T.nilable(T::Boolean),
          mandate_min_amount_inr_paise: T.nilable(Integer),
          metadata: T::Hash[Symbol, Dodopayments::MetadataItem::Variants],
          on_demand: T.nilable(Dodopayments::OnDemandSubscription::OrHash),
          one_time_product_cart:
            T.nilable(T::Array[Dodopayments::OneTimeProductCartItem::OrHash]),
          payment_link: T.nilable(T::Boolean),
          payment_method_id: T.nilable(String),
          redirect_immediately: T::Boolean,
          require_phone_number: T::Boolean,
          return_url: T.nilable(String),
          short_link: T.nilable(T::Boolean),
          show_saved_payment_methods: T::Boolean,
          tax_id: T.nilable(String),
          trial_period_days: T.nilable(Integer),
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::Models::SubscriptionCreateResponse)
      end
      def create(
        # Billing address information for the subscription
        billing:,
        # Customer details for the subscription
        customer:,
        # Unique identifier of the product to subscribe to
        product_id:,
        # Number of units to subscribe for. Must be at least 1.
        quantity:,
        # Attach addons to this subscription
        addons: nil,
        # List of payment methods allowed during checkout.
        #
        # Customers will **never** see payment methods that are **not** in this list.
        # However, adding a method here **does not guarantee** customers will see it.
        # Availability still depends on other factors (e.g., customer location, merchant
        # settings).
        allowed_payment_method_types: nil,
        # Fix the currency in which the end customer is billed. If Dodo Payments cannot
        # support that currency for this transaction, it will not proceed
        billing_currency: nil,
        # Optional business / legal name associated with the tax id. When provided
        # together with a valid tax id for a B2B purchase, this name is rendered on the
        # invoice instead of the customer's personal name.
        customer_business_name: nil,
        # DEPRECATED: Use discount_codes instead. Cannot be used together with
        # discount_codes.
        discount_code: nil,
        # Stacked discount codes to apply, in order of application. Max 20. Cannot be used
        # together with discount_code.
        discount_codes: nil,
        # Override merchant default 3DS behaviour for this subscription
        force_3ds: nil,
        # Override the merchant-level mandate floor (in INR paise) for INR e-mandates on
        # Indian-card recurring payments. The mandate amount sent to the processor is
        # `max(this_floor, actual_billing_amount)`, so this is effectively the
        # customer-facing authorization ceiling whenever billing is lower. When unset, the
        # merchant setting applies; when that's also unset, the system default of ₹15,000
        # applies.
        mandate_min_amount_inr_paise: nil,
        # Additional metadata for the subscription Defaults to empty if not specified
        metadata: nil,
        on_demand: nil,
        # List of one time products that will be bundled with the first payment for this
        # subscription
        one_time_product_cart: nil,
        # If true, generates a payment link. Defaults to false if not specified.
        payment_link: nil,
        # Optional payment method ID to use for this subscription. If provided,
        # customer_id must also be provided (via AttachExistingCustomer). The payment
        # method will be validated for eligibility with the subscription's currency.
        payment_method_id: nil,
        # If true, redirects the customer immediately after payment completion False by
        # default
        redirect_immediately: nil,
        # If true, the customer's phone number is required to create this subscription.
        # Typically set alongside `payment_link=true` so merchants can enforce phone
        # collection on the hosted payment page. Defaults to false.
        require_phone_number: nil,
        # Optional URL to redirect after successful subscription creation
        return_url: nil,
        # If true, returns a shortened payment link. Defaults to false if not specified.
        short_link: nil,
        # Display saved payment methods of a returning customer False by default
        show_saved_payment_methods: nil,
        # Tax ID in case the payment is B2B. If tax id validation fails the payment
        # creation will fail
        tax_id: nil,
        # Optional trial period in days If specified, this value overrides the trial
        # period set in the product's price Must be between 0 and 10000 days
        trial_period_days: nil,
        request_options: {}
      )
      end

      sig do
        params(
          subscription_id: String,
          locale: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::Subscription)
      end
      def retrieve(
        # Subscription Id
        subscription_id,
        # Shows the translated name, description and unit of the catalog entities in this
        # locale. The value must be a code from `GET /locales`, for example `fr`. A field
        # with no translation, an unknown code, or no code shows the base text.
        #
        # Do not send a text from a localized response back in a create or update request.
        # The base text then changes to the translated text.
        locale: nil,
        request_options: {}
      )
      end

      sig do
        params(
          subscription_id: String,
          billing: T.nilable(Dodopayments::BillingAddress::OrHash),
          cancel_at_next_billing_date: T.nilable(T::Boolean),
          cancel_reason:
            T.nilable(
              Dodopayments::SubscriptionUpdateParams::CancelReason::OrSymbol
            ),
          cancellation_comment: T.nilable(String),
          cancellation_feedback:
            T.nilable(Dodopayments::CancellationFeedback::OrSymbol),
          credit_entitlement_cart:
            T.nilable(
              T::Array[
                Dodopayments::SubscriptionUpdateParams::CreditEntitlementCart::OrHash
              ]
            ),
          customer_business_name: T.nilable(String),
          customer_name: T.nilable(String),
          disable_on_demand:
            T.nilable(
              Dodopayments::SubscriptionUpdateParams::DisableOnDemand::OrHash
            ),
          metadata:
            T.nilable(T::Hash[Symbol, Dodopayments::MetadataItem::Variants]),
          next_billing_date: T.nilable(Time),
          pause: T.nilable(T::Boolean),
          pause_at_next_billing_date: T.nilable(T::Boolean),
          resumes_at: T.nilable(Time),
          status: T.nilable(Dodopayments::SubscriptionStatus::OrSymbol),
          subscription_period_count: T.nilable(Integer),
          subscription_period_interval:
            T.nilable(Dodopayments::TimeInterval::OrSymbol),
          tax_id: T.nilable(String),
          usage_threshold_amount: T.nilable(Integer),
          usage_threshold_failure_action:
            T.nilable(Dodopayments::UsageThresholdFailureAction::OrSymbol),
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::Subscription)
      end
      def update(
        # Subscription Id
        subscription_id,
        billing: nil,
        # When set, the subscription will remain active until the end of billing period
        #
        # An on-demand subscription has no next billing date. For it, `true` fails with
        # 400, unless the same request sends `disable_on_demand`. `false` removes a
        # scheduled cancel. To cancel an on-demand subscription now, send
        # `status: cancelled`.
        cancel_at_next_billing_date: nil,
        cancel_reason: nil,
        # Free-text cancellation comment (only valid when cancelling or scheduling
        # cancellation).
        cancellation_comment: nil,
        # Customer-supplied churn reason (only valid when cancelling or scheduling
        # cancellation).
        cancellation_feedback: nil,
        # Update credit entitlement cart settings
        credit_entitlement_cart: nil,
        # Optional business / legal name associated with the tax id. When provided
        # together with a valid tax id for a B2B subscription, this name is rendered on
        # the invoice instead of the customer's personal name. Send `null` to explicitly
        # clear the business name.
        customer_business_name: nil,
        customer_name: nil,
        disable_on_demand: nil,
        # Arbitrary key-value metadata. Values can be string, integer, number, or boolean.
        metadata: nil,
        next_billing_date: nil,
        # Removed. Use `status: paused` to pause and `status: active` to resume. This
        # field always fails with 422, so a caller still on it gets a loud error instead
        # of a silent no-op.
        pause: nil,
        # `true` pauses the subscription at `next_billing_date`, the end of the paid
        # period. `false` removes the scheduled pause and its resume date. Send it alone,
        # or with `resumes_at`.
        pause_at_next_billing_date: nil,
        # The date of the automatic resume. On the resume date, the subscription becomes
        # `active` again and starts a new period. `null` removes the date. No field keeps
        # the current value.
        #
        # Send it with `pause_at_next_billing_date: true`, with `status: paused`, or alone
        # for a subscription that is paused or has a scheduled pause.
        resumes_at: nil,
        # Set to `cancelled` to cancel the subscription. See `cancel_reason`,
        # `cancellation_feedback`, `cancellation_comment`, and
        # `cancel_at_next_billing_date` for cancellation options.
        #
        # Set to `paused` to pause an active subscription. Set to `active` to resume a
        # `paused` subscription. `active` also resumes an `on_hold` subscription that has
        # an unpaid pause invoice. This voids that invoice.
        #
        # Send `paused` or `active` alone. A request that combines either with any other
        # field fails with 422. `cancelled` is not exclusive this way — see
        # `cancel_reason` and friends below.
        status: nil,
        # New number of `subscription_period_interval` units the subscription entitlement
        # should span. Used together with `subscription_period_interval` to extend the
        # subscription period. The resulting period must not be shorter than the current
        # one (this endpoint only extends).
        subscription_period_count: nil,
        # New interval unit for the subscription period. When changing the period, this
        # may be supplied alongside `subscription_period_count`; if omitted the existing
        # interval is retained.
        subscription_period_interval: nil,
        tax_id: nil,
        # When the unbilled usage reaches this amount, Dodo Payments charges the unbilled
        # usage at once. Represented in the lowest denomination of the subscription
        # currency. `null` removes the usage threshold. No field keeps the current value.
        usage_threshold_amount: nil,
        # The subscription status after a failed threshold payment. The subscription must
        # have a usage threshold. No field keeps the current value.
        usage_threshold_failure_action: nil,
        request_options: {}
      )
      end

      sig do
        params(
          billing_country:
            T::Array[
              Dodopayments::SubscriptionListParams::BillingCountry::OrSymbol
            ],
          brand_id: String,
          cancel_at_next_billing_date: T::Boolean,
          created_at_gte: Time,
          created_at_lte: Time,
          currency: Dodopayments::SubscriptionListParams::Currency::OrSymbol,
          customer_id: String,
          in_trial: T::Boolean,
          locale: String,
          next_billing_date_gte: Time,
          next_billing_date_lte: Time,
          page_number: Integer,
          page_size: Integer,
          payment_frequency_interval:
            T::Array[
              Dodopayments::SubscriptionListParams::PaymentFrequencyInterval::OrSymbol
            ],
          product_id: String,
          q: String,
          recurring_pre_tax_amount_gte: Integer,
          recurring_pre_tax_amount_lte: Integer,
          sort_by: Dodopayments::SubscriptionListParams::SortBy::OrSymbol,
          sort_order: Dodopayments::SubscriptionListParams::SortOrder::OrSymbol,
          status: Dodopayments::SubscriptionListParams::Status::OrSymbol,
          statuses: T::Array[Dodopayments::SubscriptionStatus::OrSymbol],
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(
          Dodopayments::Internal::DefaultPageNumberPagination[
            Dodopayments::Models::SubscriptionListResponse
          ]
        )
      end
      def list(
        # Filter by the billing country. Each subscription in the list has one of these
        # countries.
        billing_country: nil,
        # filter by Brand id
        brand_id: nil,
        # Filter by cancel_at_next_billing_date (subscriptions scheduled for cancellation)
        cancel_at_next_billing_date: nil,
        # Get events after this created time
        created_at_gte: nil,
        # Get events created before this time
        created_at_lte: nil,
        # Filter by currency
        currency: nil,
        # Filter by customer id
        customer_id: nil,
        # Filter by the trial. `true` gives the subscriptions with a trial that runs now:
        # `status` is `active` and `trial_end` is after the current time. `false` gives
        # all other subscriptions. For a business with a very large number of
        # subscriptions, `false` can use all of the time of a list query. Then add a
        # filter, for example `created_at_gte`.
        in_trial: nil,
        # Shows the translated name, description and unit of the catalog entities in this
        # locale. The value must be a code from `GET /locales`, for example `fr`. A field
        # with no translation, an unknown code, or no code shows the base text.
        #
        # Do not send a text from a localized response back in a create or update request.
        # The base text then changes to the translated text.
        locale: nil,
        # Get the subscriptions with a next billing date at or after this time
        next_billing_date_gte: nil,
        # Get the subscriptions with a next billing date at or before this time
        next_billing_date_lte: nil,
        # Page number default is 0
        page_number: nil,
        # Page size default is 10 max is 100
        page_size: nil,
        # Filter by the payment interval, for example `Month` or `Year`. Each subscription
        # in the list has one of these intervals.
        payment_frequency_interval: nil,
        # Filter by product id
        product_id: nil,
        # Find the subscriptions that contain this text in the subscription id, the
        # metadata, or the id, name or email of the customer. The text has 3 to 100
        # characters.
        q: nil,
        # Get the subscriptions with a `recurring_pre_tax_amount` that is equal to or more
        # than this value, in the smallest unit of the subscription currency.
        recurring_pre_tax_amount_gte: nil,
        # Get the subscriptions with a `recurring_pre_tax_amount` that is equal to or less
        # than this value, in the smallest unit of the subscription currency.
        recurring_pre_tax_amount_lte: nil,
        # The field that sets the order of the list. The default is `created_at`. `amount`
        # compares `recurring_pre_tax_amount`, and it needs a `currency` filter.
        # Subscriptions with the same value are in `created_at` order, then in
        # `subscription_id` order. These orders also follow `sort_order`.
        sort_by: nil,
        # The direction of the sort. The default is `desc`.
        sort_order: nil,
        # Filter by status
        status: nil,
        # Filter by more than one status. Each subscription in the list has one of these
        # statuses. With `status`, each subscription must also have that status.
        statuses: nil,
        request_options: {}
      )
      end

      sig do
        params(
          subscription_id: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).void
      end
      def cancel_change_plan(
        # Subscription Id
        subscription_id,
        request_options: {}
      )
      end

      sig do
        params(
          subscription_id: String,
          product_id: String,
          proration_billing_mode:
            Dodopayments::UpdateSubscriptionPlanReq::ProrationBillingMode::OrSymbol,
          quantity: Integer,
          adaptive_currency_fees_inclusive: T.nilable(T::Boolean),
          addons: T.nilable(T::Array[Dodopayments::AttachAddon::OrHash]),
          cancel_older_payment_link: T::Boolean,
          cancel_scheduled_change_plan: T::Boolean,
          collect_via_payment_link: T::Boolean,
          credit:
            T.nilable(
              Dodopayments::UpdateSubscriptionPlanReq::Credit::OrSymbol
            ),
          discount_code: T.nilable(String),
          discount_codes: T.nilable(T::Array[String]),
          effective_at:
            Dodopayments::UpdateSubscriptionPlanReq::EffectiveAt::OrSymbol,
          invoice:
            T.nilable(Dodopayments::UpdateSubscriptionPlanReq::Invoice::OrHash),
          metadata:
            T.nilable(T::Hash[Symbol, Dodopayments::MetadataItem::Variants]),
          on_payment_failure:
            T.nilable(
              Dodopayments::UpdateSubscriptionPlanReq::OnPaymentFailure::OrSymbol
            ),
          return_url: T.nilable(String),
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::Models::SubscriptionChangePlanResponse)
      end
      def change_plan(
        # Subscription Id
        subscription_id,
        # Unique identifier of the product to subscribe to
        product_id:,
        # Proration Billing Mode
        proration_billing_mode:,
        # Number of units to subscribe for. Must be at least 1.
        quantity:,
        # Whether adaptive currency fees should be included in the price (true) or added
        # on top (false). If not specified, uses the subscription's stored setting.
        adaptive_currency_fees_inclusive: nil,
        # Addons for the new plan. Note : Leaving this empty would remove any existing
        # addons
        addons: nil,
        # Cancel the payment link of a pending plan change, so that this change can
        # replace it.
        #
        # The link is cancelled only if the customer has not started to pay. A paid or
        # in-progress payment gives a `409`. A failed cancel gives a `503`, and a retry is
        # safe.
        #
        # The request is validated before the cancel. A later failure, for example an
        # amount below the minimum, leaves the subscription on its current plan with no
        # open link. A retry is safe.
        #
        # The preview route shares this request body and ignores this field.
        cancel_older_payment_link: nil,
        # Replace a scheduled plan change with this one.
        #
        # The scheduled change is cancelled by the transaction that applies this change. A
        # change that never applies leaves the schedule in place.
        #
        # `effective_at: next_billing_date` is allowed. The new schedule then replaces the
        # old one in the request transaction.
        #
        # A pending plan change still gets a `409`. This field does not affect it.
        #
        # The preview route shares this request body, so a preview that sets this field
        # also passes the scheduled-change `409`.
        cancel_scheduled_change_plan: nil,
        # Collect the plan-change amount with a payment link. The customer then pays on a
        # checkout page.
        #
        # The business needs the `allow_plan_change_via_payment_link` capability. The
        # request needs `effective_at: immediately`. The request also needs
        # `on_payment_failure: prevent_change`.
        #
        # The preview route shares this request body and ignores this field.
        collect_via_payment_link: nil,
        # Where a downgrade credit goes. Only invoice-led subscriptions read it. The
        # default is `customer_balance`.
        credit: nil,
        # DEPRECATED: Use discount_codes instead. Cannot be used together with
        # discount_codes.
        discount_code: nil,
        # Stacked discount codes to apply to the new plan. Max 20. Cannot be used together
        # with discount_code. If provided, replaces any existing discount codes. Empty
        # array removes all discounts. If not provided (None), existing discounts with
        # preserve_on_plan_change=true are preserved.
        discount_codes: nil,
        # When to apply the plan change.
        #
        # - `immediately` (default): Apply the plan change right away
        # - `next_billing_date`: Schedule the change for the next billing date
        effective_at: nil,
        # The invoice of a plan change billed now. Only invoice-led subscriptions read it.
        invoice: nil,
        # Metadata for the payment. If not passed, the metadata of the subscription will
        # be taken
        metadata: nil,
        # Controls behavior when the plan change payment fails.
        #
        # - `prevent_change`: Keep subscription on current plan until payment succeeds
        # - `apply_change` (default): Apply plan change immediately regardless of payment
        #   outcome
        #
        # With `effective_at: next_billing_date`, the plan change payment replaces the
        # renewal payment. If that payment fails with `prevent_change`, the plan change is
        # cancelled. The subscription then renews on the current plan, with the usual
        # payment retries.
        #
        # If not specified, uses the business-level default setting.
        on_payment_failure: nil,
        # The URL that receives the customer after they pay the payment link. Needs
        # `collect_via_payment_link: true`. Without it, the request gets a `422`. A change
        # that collects no money issues no link and does not use the URL. The preview
        # route validates this field but does not use it.
        #
        # The redirect adds `subscription_id`, `payment_id` and `status`. The `status`
        # value is the status of the plan-change payment. It is not the status of the
        # subscription. When that payment fails, the subscription stays active on its
        # current plan. To try again, call this endpoint again to get a new link. The new
        # plan can apply after the redirect, when the payment webhook arrives.
        return_url: nil,
        request_options: {}
      )
      end

      sig do
        params(
          subscription_id: String,
          product_price: Integer,
          adaptive_currency_fees_inclusive: T.nilable(T::Boolean),
          customer_balance_config:
            T.nilable(
              Dodopayments::SubscriptionChargeParams::CustomerBalanceConfig::OrHash
            ),
          metadata:
            T.nilable(T::Hash[Symbol, Dodopayments::MetadataItem::Variants]),
          product_currency: T.nilable(Dodopayments::Currency::OrSymbol),
          product_description: T.nilable(String),
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::Models::SubscriptionChargeResponse)
      end
      def charge(
        # Subscription Id
        subscription_id,
        # The product price. Represented in the lowest denomination of the currency (e.g.,
        # cents for USD). For example, to charge $1.00, pass `100`.
        product_price:,
        # Whether adaptive currency fees should be included in the product_price (true) or
        # added on top (false). This field is ignored if adaptive pricing is not enabled
        # for the business.
        adaptive_currency_fees_inclusive: nil,
        # Specify how customer balance is used for the payment
        customer_balance_config: nil,
        # Metadata for the payment. If not passed, the metadata of the subscription will
        # be taken
        metadata: nil,
        # Optional currency of the product price. If not specified, defaults to the
        # currency of the product.
        product_currency: nil,
        # Optional product description override for billing and line items. If not
        # specified, the stored description of the product will be used.
        product_description: nil,
        request_options: {}
      )
      end

      sig do
        params(
          subscription_id: String,
          product_id: String,
          proration_billing_mode:
            Dodopayments::UpdateSubscriptionPlanReq::ProrationBillingMode::OrSymbol,
          quantity: Integer,
          adaptive_currency_fees_inclusive: T.nilable(T::Boolean),
          addons: T.nilable(T::Array[Dodopayments::AttachAddon::OrHash]),
          cancel_older_payment_link: T::Boolean,
          cancel_scheduled_change_plan: T::Boolean,
          collect_via_payment_link: T::Boolean,
          credit:
            T.nilable(
              Dodopayments::UpdateSubscriptionPlanReq::Credit::OrSymbol
            ),
          discount_code: T.nilable(String),
          discount_codes: T.nilable(T::Array[String]),
          effective_at:
            Dodopayments::UpdateSubscriptionPlanReq::EffectiveAt::OrSymbol,
          invoice:
            T.nilable(Dodopayments::UpdateSubscriptionPlanReq::Invoice::OrHash),
          metadata:
            T.nilable(T::Hash[Symbol, Dodopayments::MetadataItem::Variants]),
          on_payment_failure:
            T.nilable(
              Dodopayments::UpdateSubscriptionPlanReq::OnPaymentFailure::OrSymbol
            ),
          return_url: T.nilable(String),
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::Models::SubscriptionPreviewChangePlanResponse)
      end
      def preview_change_plan(
        # Subscription Id
        subscription_id,
        # Unique identifier of the product to subscribe to
        product_id:,
        # Proration Billing Mode
        proration_billing_mode:,
        # Number of units to subscribe for. Must be at least 1.
        quantity:,
        # Whether adaptive currency fees should be included in the price (true) or added
        # on top (false). If not specified, uses the subscription's stored setting.
        adaptive_currency_fees_inclusive: nil,
        # Addons for the new plan. Note : Leaving this empty would remove any existing
        # addons
        addons: nil,
        # Cancel the payment link of a pending plan change, so that this change can
        # replace it.
        #
        # The link is cancelled only if the customer has not started to pay. A paid or
        # in-progress payment gives a `409`. A failed cancel gives a `503`, and a retry is
        # safe.
        #
        # The request is validated before the cancel. A later failure, for example an
        # amount below the minimum, leaves the subscription on its current plan with no
        # open link. A retry is safe.
        #
        # The preview route shares this request body and ignores this field.
        cancel_older_payment_link: nil,
        # Replace a scheduled plan change with this one.
        #
        # The scheduled change is cancelled by the transaction that applies this change. A
        # change that never applies leaves the schedule in place.
        #
        # `effective_at: next_billing_date` is allowed. The new schedule then replaces the
        # old one in the request transaction.
        #
        # A pending plan change still gets a `409`. This field does not affect it.
        #
        # The preview route shares this request body, so a preview that sets this field
        # also passes the scheduled-change `409`.
        cancel_scheduled_change_plan: nil,
        # Collect the plan-change amount with a payment link. The customer then pays on a
        # checkout page.
        #
        # The business needs the `allow_plan_change_via_payment_link` capability. The
        # request needs `effective_at: immediately`. The request also needs
        # `on_payment_failure: prevent_change`.
        #
        # The preview route shares this request body and ignores this field.
        collect_via_payment_link: nil,
        # Where a downgrade credit goes. Only invoice-led subscriptions read it. The
        # default is `customer_balance`.
        credit: nil,
        # DEPRECATED: Use discount_codes instead. Cannot be used together with
        # discount_codes.
        discount_code: nil,
        # Stacked discount codes to apply to the new plan. Max 20. Cannot be used together
        # with discount_code. If provided, replaces any existing discount codes. Empty
        # array removes all discounts. If not provided (None), existing discounts with
        # preserve_on_plan_change=true are preserved.
        discount_codes: nil,
        # When to apply the plan change.
        #
        # - `immediately` (default): Apply the plan change right away
        # - `next_billing_date`: Schedule the change for the next billing date
        effective_at: nil,
        # The invoice of a plan change billed now. Only invoice-led subscriptions read it.
        invoice: nil,
        # Metadata for the payment. If not passed, the metadata of the subscription will
        # be taken
        metadata: nil,
        # Controls behavior when the plan change payment fails.
        #
        # - `prevent_change`: Keep subscription on current plan until payment succeeds
        # - `apply_change` (default): Apply plan change immediately regardless of payment
        #   outcome
        #
        # With `effective_at: next_billing_date`, the plan change payment replaces the
        # renewal payment. If that payment fails with `prevent_change`, the plan change is
        # cancelled. The subscription then renews on the current plan, with the usual
        # payment retries.
        #
        # If not specified, uses the business-level default setting.
        on_payment_failure: nil,
        # The URL that receives the customer after they pay the payment link. Needs
        # `collect_via_payment_link: true`. Without it, the request gets a `422`. A change
        # that collects no money issues no link and does not use the URL. The preview
        # route validates this field but does not use it.
        #
        # The redirect adds `subscription_id`, `payment_id` and `status`. The `status`
        # value is the status of the plan-change payment. It is not the status of the
        # subscription. When that payment fails, the subscription stays active on its
        # current plan. To try again, call this endpoint again to get a new link. The new
        # plan can apply after the redirect, when the payment webhook arrives.
        return_url: nil,
        request_options: {}
      )
      end

      sig do
        params(
          subscription_id: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::Models::SubscriptionRetrieveCreditUsageResponse)
      end
      def retrieve_credit_usage(
        # Subscription ID
        subscription_id,
        request_options: {}
      )
      end

      # Prices the next cycle invoice of an invoice-led subscription. The invoice ID in
      # the response is not stored, so the response has no allowed actions and no
      # editable fields.
      sig do
        params(
          subscription_id: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::Invoice)
      end
      def retrieve_upcoming_invoice(
        # Subscription ID
        subscription_id,
        request_options: {}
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
      sig do
        params(
          subscription_id: String,
          end_date: T.nilable(Time),
          meter_id: T.nilable(String),
          page_number: T.nilable(Integer),
          page_size: T.nilable(Integer),
          start_date: T.nilable(Time),
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(
          Dodopayments::Internal::DefaultPageNumberPagination[
            Dodopayments::Models::SubscriptionRetrieveUsageHistoryResponse
          ]
        )
      end
      def retrieve_usage_history(
        # Unique subscription identifier
        subscription_id,
        # Filter by end date (inclusive)
        end_date: nil,
        # Filter by specific meter ID
        meter_id: nil,
        # Page number (default: 0)
        page_number: nil,
        # Page size (default: 10, max: 100)
        page_size: nil,
        # Filter by start date (inclusive)
        start_date: nil,
        request_options: {}
      )
      end

      # Creates an invoice-led subscription and a first invoice for the trial. A free
      # trial gets a paid $0 invoice. A paid trial gets an open invoice for the trial
      # fee, and the subscription starts when the customer pays it. The first invoice
      # after the trial bills the full price at `trial_ends_at`.
      sig do
        params(
          collection_method: Dodopayments::CollectionMethod::OrSymbol,
          currency: Dodopayments::Currency::OrSymbol,
          customer_id: String,
          product_id: String,
          billing_address:
            T.nilable(
              Dodopayments::SubscriptionStartTrialParams::BillingAddress::OrHash
            ),
          payment_method_id: T.nilable(String),
          payment_terms:
            T.nilable(
              T.any(
                Dodopayments::SubscriptionStartTrialParams::PaymentTerms::DueOnReceipt::OrHash,
                Dodopayments::SubscriptionStartTrialParams::PaymentTerms::Net::OrHash
              )
            ),
          quantity: Integer,
          review_required: T::Boolean,
          tax_id: T.nilable(String),
          trial_period_days: T.nilable(Integer),
          idempotency_key: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::Models::SubscriptionStartTrialResponse)
      end
      def start_trial(
        # Body param
        collection_method:,
        # Body param
        currency:,
        # Body param
        customer_id:,
        # Body param: A recurring product.
        product_id:,
        # Body param: The billing address of an invoice request.
        billing_address: nil,
        # Body param: A saved card of the customer. Automatic charge needs it.
        payment_method_id: nil,
        # Body param: The terms of the trial fee invoice and of the invoices after the
        # trial.
        payment_terms: nil,
        # Body param
        quantity: nil,
        # Body param: `true` keeps each renewal draft for review before it finalises.
        review_required: nil,
        # Body param
        tax_id: nil,
        # Body param: 1 to 730 days. When this is not set, the product trial applies and
        # the trial misuse check runs.
        trial_period_days: nil,
        # Header param: A key of 1 to 255 characters. A repeat with the same key returns
        # the first trial.
        idempotency_key: nil,
        request_options: {}
      )
      end

      # For an invoice-led subscription, billing charges the open invoices after the
      # change, so the response has no payment.
      sig do
        params(
          subscription_id: String,
          payment_method:
            T.any(
              Dodopayments::SubscriptionUpdatePaymentMethodParams::PaymentMethod::New::OrHash,
              Dodopayments::SubscriptionUpdatePaymentMethodParams::PaymentMethod::Existing::OrHash
            ),
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::Models::SubscriptionUpdatePaymentMethodResponse)
      end
      def update_payment_method(
        # Subscription Id
        subscription_id,
        payment_method:,
        request_options: {}
      )
      end

      # @api private
      sig { params(client: Dodopayments::Client).returns(T.attached_class) }
      def self.new(client:)
      end
    end
  end
end

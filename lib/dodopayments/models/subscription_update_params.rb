# frozen_string_literal: true

module Dodopayments
  module Models
    # @see Dodopayments::Resources::Subscriptions#update
    class SubscriptionUpdateParams < Dodopayments::Internal::Type::BaseModel
      extend Dodopayments::Internal::Type::RequestParameters::Converter
      include Dodopayments::Internal::Type::RequestParameters

      # @!attribute subscription_id
      #
      #   @return [String]
      required :subscription_id, String

      # @!attribute billing
      #
      #   @return [Dodopayments::Models::BillingAddress, nil]
      optional :billing, -> { Dodopayments::BillingAddress }, nil?: true

      # @!attribute cancel_at_next_billing_date
      #   When set, the subscription will remain active until the end of billing period
      #
      #   An on-demand subscription has no next billing date. For it, `true` fails with
      #   400, unless the same request sends `disable_on_demand`. `false` removes a
      #   scheduled cancel. To cancel an on-demand subscription now, send
      #   `status: cancelled`.
      #
      #   @return [Boolean, nil]
      optional :cancel_at_next_billing_date, Dodopayments::Internal::Type::Boolean, nil?: true

      # @!attribute cancel_reason
      #
      #   @return [Symbol, Dodopayments::Models::SubscriptionUpdateParams::CancelReason, nil]
      optional :cancel_reason, enum: -> { Dodopayments::SubscriptionUpdateParams::CancelReason }, nil?: true

      # @!attribute cancellation_comment
      #   Free-text cancellation comment (only valid when cancelling or scheduling
      #   cancellation).
      #
      #   @return [String, nil]
      optional :cancellation_comment, String, nil?: true

      # @!attribute cancellation_feedback
      #   Customer-supplied churn reason (only valid when cancelling or scheduling
      #   cancellation).
      #
      #   @return [Symbol, Dodopayments::Models::CancellationFeedback, nil]
      optional :cancellation_feedback, enum: -> { Dodopayments::CancellationFeedback }, nil?: true

      # @!attribute credit_entitlement_cart
      #   Update credit entitlement cart settings
      #
      #   @return [Array<Dodopayments::Models::SubscriptionUpdateParams::CreditEntitlementCart>, nil]
      optional :credit_entitlement_cart,
               -> {
                 Dodopayments::Internal::Type::ArrayOf[Dodopayments::SubscriptionUpdateParams::CreditEntitlementCart]
               },
               nil?: true

      # @!attribute customer_business_name
      #   Optional business / legal name associated with the tax id. When provided
      #   together with a valid tax id for a B2B subscription, this name is rendered on
      #   the invoice instead of the customer's personal name. Send `null` to explicitly
      #   clear the business name.
      #
      #   @return [String, nil]
      optional :customer_business_name, String, nil?: true

      # @!attribute customer_name
      #
      #   @return [String, nil]
      optional :customer_name, String, nil?: true

      # @!attribute disable_on_demand
      #
      #   @return [Dodopayments::Models::SubscriptionUpdateParams::DisableOnDemand, nil]
      optional :disable_on_demand, -> { Dodopayments::SubscriptionUpdateParams::DisableOnDemand }, nil?: true

      # @!attribute metadata
      #   Arbitrary key-value metadata. Values can be string, integer, number, or boolean.
      #
      #   @return [Hash{Symbol=>String, Float, Boolean}, nil]
      optional :metadata,
               -> { Dodopayments::Internal::Type::HashOf[union: Dodopayments::MetadataItem] },
               nil?: true

      # @!attribute next_billing_date
      #
      #   @return [Time, nil]
      optional :next_billing_date, Time, nil?: true

      # @!attribute pause
      #   Removed. Use `status: paused` to pause and `status: active` to resume. This
      #   field always fails with 422, so a caller still on it gets a loud error instead
      #   of a silent no-op.
      #
      #   @return [Boolean, nil]
      optional :pause, Dodopayments::Internal::Type::Boolean, nil?: true

      # @!attribute pause_at_next_billing_date
      #   `true` pauses the subscription at `next_billing_date`, the end of the paid
      #   period. `false` removes the scheduled pause and its resume date. Send it alone,
      #   or with `resumes_at`.
      #
      #   @return [Boolean, nil]
      optional :pause_at_next_billing_date, Dodopayments::Internal::Type::Boolean, nil?: true

      # @!attribute resumes_at
      #   The date of the automatic resume. On the resume date, the subscription becomes
      #   `active` again and starts a new period. `null` removes the date. No field keeps
      #   the current value.
      #
      #   Send it with `pause_at_next_billing_date: true`, with `status: paused`, or alone
      #   for a subscription that is paused or has a scheduled pause.
      #
      #   @return [Time, nil]
      optional :resumes_at, Time, nil?: true

      # @!attribute status
      #   Set to `cancelled` to cancel the subscription. See `cancel_reason`,
      #   `cancellation_feedback`, `cancellation_comment`, and
      #   `cancel_at_next_billing_date` for cancellation options.
      #
      #   Set to `paused` to pause an active subscription. Set to `active` to resume a
      #   `paused` subscription. `active` also resumes an `on_hold` subscription that has
      #   an unpaid pause invoice. This voids that invoice.
      #
      #   Send `paused` or `active` alone. A request that combines either with any other
      #   field fails with 422. `cancelled` is not exclusive this way — see
      #   `cancel_reason` and friends below.
      #
      #   @return [Symbol, Dodopayments::Models::SubscriptionStatus, nil]
      optional :status, enum: -> { Dodopayments::SubscriptionStatus }, nil?: true

      # @!attribute subscription_period_count
      #   New number of `subscription_period_interval` units the subscription entitlement
      #   should span. Used together with `subscription_period_interval` to extend the
      #   subscription period. The resulting period must not be shorter than the current
      #   one (this endpoint only extends).
      #
      #   @return [Integer, nil]
      optional :subscription_period_count, Integer, nil?: true

      # @!attribute subscription_period_interval
      #   New interval unit for the subscription period. When changing the period, this
      #   may be supplied alongside `subscription_period_count`; if omitted the existing
      #   interval is retained.
      #
      #   @return [Symbol, Dodopayments::Models::TimeInterval, nil]
      optional :subscription_period_interval, enum: -> { Dodopayments::TimeInterval }, nil?: true

      # @!attribute tax_id
      #
      #   @return [String, nil]
      optional :tax_id, String, nil?: true

      # @!attribute usage_threshold_amount
      #   When the unbilled usage reaches this amount, Dodo Payments charges the unbilled
      #   usage at once. Represented in the lowest denomination of the subscription
      #   currency. `null` removes the usage threshold. No field keeps the current value.
      #
      #   @return [Integer, nil]
      optional :usage_threshold_amount, Integer, nil?: true

      # @!attribute usage_threshold_failure_action
      #   The subscription status after a failed threshold payment. The subscription must
      #   have a usage threshold. No field keeps the current value.
      #
      #   @return [Symbol, Dodopayments::Models::UsageThresholdFailureAction, nil]
      optional :usage_threshold_failure_action,
               enum: -> { Dodopayments::UsageThresholdFailureAction },
               nil?: true

      # @!method initialize(subscription_id:, billing: nil, cancel_at_next_billing_date: nil, cancel_reason: nil, cancellation_comment: nil, cancellation_feedback: nil, credit_entitlement_cart: nil, customer_business_name: nil, customer_name: nil, disable_on_demand: nil, metadata: nil, next_billing_date: nil, pause: nil, pause_at_next_billing_date: nil, resumes_at: nil, status: nil, subscription_period_count: nil, subscription_period_interval: nil, tax_id: nil, usage_threshold_amount: nil, usage_threshold_failure_action: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::SubscriptionUpdateParams} for more details.
      #
      #   @param subscription_id [String]
      #
      #   @param billing [Dodopayments::Models::BillingAddress, nil]
      #
      #   @param cancel_at_next_billing_date [Boolean, nil] When set, the subscription will remain active until the end of billing period
      #
      #   @param cancel_reason [Symbol, Dodopayments::Models::SubscriptionUpdateParams::CancelReason, nil]
      #
      #   @param cancellation_comment [String, nil] Free-text cancellation comment (only valid when cancelling or scheduling cancell
      #
      #   @param cancellation_feedback [Symbol, Dodopayments::Models::CancellationFeedback, nil] Customer-supplied churn reason (only valid when cancelling or scheduling cancell
      #
      #   @param credit_entitlement_cart [Array<Dodopayments::Models::SubscriptionUpdateParams::CreditEntitlementCart>, nil] Update credit entitlement cart settings
      #
      #   @param customer_business_name [String, nil] Optional business / legal name associated with the tax id. When provided
      #
      #   @param customer_name [String, nil]
      #
      #   @param disable_on_demand [Dodopayments::Models::SubscriptionUpdateParams::DisableOnDemand, nil]
      #
      #   @param metadata [Hash{Symbol=>String, Float, Boolean}, nil] Arbitrary key-value metadata. Values can be string, integer, number, or boolean.
      #
      #   @param next_billing_date [Time, nil]
      #
      #   @param pause [Boolean, nil] Removed. Use `status: paused` to pause and `status: active` to resume.
      #
      #   @param pause_at_next_billing_date [Boolean, nil] `true` pauses the subscription at `next_billing_date`, the end of the paid perio
      #
      #   @param resumes_at [Time, nil] The date of the automatic resume. On the resume date, the subscription becomes
      #
      #   @param status [Symbol, Dodopayments::Models::SubscriptionStatus, nil] Set to `cancelled` to cancel the subscription. See `cancel_reason`,
      #
      #   @param subscription_period_count [Integer, nil] New number of `subscription_period_interval` units the subscription
      #
      #   @param subscription_period_interval [Symbol, Dodopayments::Models::TimeInterval, nil] New interval unit for the subscription period. When changing the period,
      #
      #   @param tax_id [String, nil]
      #
      #   @param usage_threshold_amount [Integer, nil] When the unbilled usage reaches this amount, Dodo Payments charges the unbilled
      #
      #   @param usage_threshold_failure_action [Symbol, Dodopayments::Models::UsageThresholdFailureAction, nil] The subscription status after a failed threshold payment. The subscription must
      #
      #   @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}]

      module CancelReason
        extend Dodopayments::Internal::Type::Enum

        CANCELLED_BY_CUSTOMER = :cancelled_by_customer
        CANCELLED_BY_MERCHANT = :cancelled_by_merchant
        CANCELLED_BY_MERCHANT_SEND_DUNNING = :cancelled_by_merchant_send_dunning
        CANCELLED_BY_MERCHANT_GRACE_PERIOD_EXPIRED = :cancelled_by_merchant_grace_period_expired
        DODO_TEAM = :dodo_team

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      class CreditEntitlementCart < Dodopayments::Internal::Type::BaseModel
        # @!attribute credit_entitlement_id
        #
        #   @return [String]
        required :credit_entitlement_id, String

        # @!attribute auto_top_up
        #   Auto top-up settings of this credit entitlement on the subscription. The object
        #   replaces all 4 settings.
        #
        #   @return [Dodopayments::Models::AutoTopUpRequest, nil]
        optional :auto_top_up, -> { Dodopayments::AutoTopUpRequest }, nil?: true

        # @!attribute credits_amount
        #
        #   @return [String, nil]
        optional :credits_amount, String, nil?: true

        # @!attribute expires_after_days
        #   The number of days until the credits of each new grant expire. On a row with
        #   `expires_at_renewal`, the credits also expire at the next renewal or plan
        #   change. The earlier time applies.
        #
        #   @return [Integer, nil]
        optional :expires_after_days, Integer, nil?: true

        # @!attribute low_balance_threshold_percent
        #
        #   @return [Integer, nil]
        optional :low_balance_threshold_percent, Integer, nil?: true

        # @!attribute max_rollover_count
        #
        #   @return [Integer, nil]
        optional :max_rollover_count, Integer, nil?: true

        # @!attribute overage_enabled
        #
        #   @return [Boolean, nil]
        optional :overage_enabled, Dodopayments::Internal::Type::Boolean, nil?: true

        # @!attribute overage_limit
        #
        #   @return [String, nil]
        optional :overage_limit, String, nil?: true

        # @!attribute rollover_enabled
        #
        #   @return [Boolean, nil]
        optional :rollover_enabled, Dodopayments::Internal::Type::Boolean, nil?: true

        # @!attribute rollover_percentage
        #
        #   @return [Integer, nil]
        optional :rollover_percentage, Integer, nil?: true

        # @!attribute rollover_timeframe_count
        #
        #   @return [Integer, nil]
        optional :rollover_timeframe_count, Integer, nil?: true

        # @!attribute rollover_timeframe_interval
        #   Unit of a duration count (e.g. license-key validity period).
        #
        #   @return [Symbol, Dodopayments::Models::TimeInterval, nil]
        optional :rollover_timeframe_interval, enum: -> { Dodopayments::TimeInterval }, nil?: true

        # @!method initialize(credit_entitlement_id:, auto_top_up: nil, credits_amount: nil, expires_after_days: nil, low_balance_threshold_percent: nil, max_rollover_count: nil, overage_enabled: nil, overage_limit: nil, rollover_enabled: nil, rollover_percentage: nil, rollover_timeframe_count: nil, rollover_timeframe_interval: nil)
        #   Some parameter documentations has been truncated, see
        #   {Dodopayments::Models::SubscriptionUpdateParams::CreditEntitlementCart} for more
        #   details.
        #
        #   @param credit_entitlement_id [String]
        #
        #   @param auto_top_up [Dodopayments::Models::AutoTopUpRequest, nil] Auto top-up settings of this credit entitlement on the subscription. The object
        #
        #   @param credits_amount [String, nil]
        #
        #   @param expires_after_days [Integer, nil] The number of days until the credits of each new grant expire. On a row with
        #
        #   @param low_balance_threshold_percent [Integer, nil]
        #
        #   @param max_rollover_count [Integer, nil]
        #
        #   @param overage_enabled [Boolean, nil]
        #
        #   @param overage_limit [String, nil]
        #
        #   @param rollover_enabled [Boolean, nil]
        #
        #   @param rollover_percentage [Integer, nil]
        #
        #   @param rollover_timeframe_count [Integer, nil]
        #
        #   @param rollover_timeframe_interval [Symbol, Dodopayments::Models::TimeInterval, nil] Unit of a duration count (e.g. license-key validity period).
      end

      class DisableOnDemand < Dodopayments::Internal::Type::BaseModel
        # @!attribute next_billing_date
        #
        #   @return [Time]
        required :next_billing_date, Time

        # @!method initialize(next_billing_date:)
        #   @param next_billing_date [Time]
      end
    end
  end
end

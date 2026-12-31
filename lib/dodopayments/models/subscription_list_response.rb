# frozen_string_literal: true

module Dodopayments
  module Models
    # @see Dodopayments::Resources::Subscriptions#list
    class SubscriptionListResponse < Dodopayments::Internal::Type::BaseModel
      # @!attribute billing
      #   Billing address details for payments
      #
      #   @return [Dodopayments::Models::BillingAddress]
      required :billing, -> { Dodopayments::BillingAddress }

      # @!attribute billing_mode
      #   `invoice_led` when invoices bill the subscription. `normal` otherwise.
      #
      #   @return [Symbol, Dodopayments::Models::SubscriptionListResponse::BillingMode]
      required :billing_mode, enum: -> { Dodopayments::Models::SubscriptionListResponse::BillingMode }

      # @!attribute cancel_at_next_billing_date
      #   Indicates if the subscription will cancel at the next billing date
      #
      #   @return [Boolean]
      required :cancel_at_next_billing_date, Dodopayments::Internal::Type::Boolean

      # @!attribute created_at
      #   Timestamp when the subscription was created
      #
      #   @return [Time]
      required :created_at, Time

      # @!attribute currency
      #   Currency used for the subscription payments
      #
      #   @return [Symbol, Dodopayments::Models::Currency]
      required :currency, enum: -> { Dodopayments::Currency }

      # @!attribute customer
      #   Customer details associated with the subscription
      #
      #   @return [Dodopayments::Models::CustomerLimitedDetails]
      required :customer, -> { Dodopayments::CustomerLimitedDetails }

      # @!attribute discounts
      #   All stacked discounts applied, in order of application
      #
      #   @return [Array<Dodopayments::Models::SubscriptionListResponse::Discount>]
      required :discounts,
               -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::Models::SubscriptionListResponse::Discount] }

      # @!attribute has_payment_method
      #   Whether a payment method is on file. False while a card-optional subscription
      #   waits for the customer to add one.
      #
      #   @return [Boolean]
      required :has_payment_method, Dodopayments::Internal::Type::Boolean

      # @!attribute metadata
      #   Additional custom data associated with the subscription
      #
      #   @return [Hash{Symbol=>String, Float, Boolean}]
      required :metadata, -> { Dodopayments::Internal::Type::HashOf[union: Dodopayments::MetadataItem] }

      # @!attribute next_billing_date
      #   Timestamp of the next scheduled billing. Indicates the end of current billing
      #   period
      #
      #   @return [Time]
      required :next_billing_date, Time

      # @!attribute on_demand
      #   Wether the subscription is on-demand or not
      #
      #   @return [Boolean]
      required :on_demand, Dodopayments::Internal::Type::Boolean

      # @!attribute pause_at_next_billing_date
      #   Indicates if the subscription will pause at the next billing date
      #
      #   @return [Boolean]
      required :pause_at_next_billing_date, Dodopayments::Internal::Type::Boolean

      # @!attribute payment_frequency_count
      #   Number of payment frequency intervals
      #
      #   @return [Integer]
      required :payment_frequency_count, Integer

      # @!attribute payment_frequency_interval
      #   Time interval for payment frequency (e.g. month, year)
      #
      #   @return [Symbol, Dodopayments::Models::TimeInterval]
      required :payment_frequency_interval, enum: -> { Dodopayments::TimeInterval }

      # @!attribute previous_billing_date
      #   Timestamp of the last payment. Indicates the start of current billing period
      #
      #   @return [Time]
      required :previous_billing_date, Time

      # @!attribute product_id
      #   Identifier of the product associated with this subscription
      #
      #   @return [String]
      required :product_id, String

      # @!attribute quantity
      #   Number of units/items included in the subscription
      #
      #   @return [Integer]
      required :quantity, Integer

      # @!attribute recurring_pre_tax_amount
      #   Amount charged before tax for each recurring payment in the currency's smallest
      #   unit (cents for USD, yen for JPY, fils for KWD)
      #
      #   @return [Integer]
      required :recurring_pre_tax_amount, Integer

      # @!attribute status
      #   Current status of the subscription
      #
      #   @return [Symbol, Dodopayments::Models::SubscriptionStatus]
      required :status, enum: -> { Dodopayments::SubscriptionStatus }

      # @!attribute subscription_id
      #   Unique identifier for the subscription
      #
      #   @return [String]
      required :subscription_id, String

      # @!attribute subscription_period_count
      #   Number of subscription period intervals
      #
      #   @return [Integer]
      required :subscription_period_count, Integer

      # @!attribute subscription_period_interval
      #   Time interval for the subscription period (e.g. month, year)
      #
      #   @return [Symbol, Dodopayments::Models::TimeInterval]
      required :subscription_period_interval, enum: -> { Dodopayments::TimeInterval }

      # @!attribute tax_inclusive
      #   Indicates if the recurring_pre_tax_amount is tax inclusive
      #
      #   @return [Boolean]
      required :tax_inclusive, Dodopayments::Internal::Type::Boolean

      # @!attribute trial_period_days
      #   Number of days in the trial period (0 if no trial)
      #
      #   @return [Integer]
      required :trial_period_days, Integer

      # @!attribute trial_type
      #   The type of the trial. `none` when the subscription has no trial. An imported
      #   subscription shows `none`.
      #
      #   @return [Symbol, Dodopayments::Models::TrialType]
      required :trial_type, enum: -> { Dodopayments::TrialType }

      # @!attribute cancelled_at
      #   Cancelled timestamp if the subscription is cancelled
      #
      #   @return [Time, nil]
      optional :cancelled_at, Time, nil?: true

      # @!attribute cancelled_by
      #   The caller that cancelled the subscription or scheduled its cancel. `null` when
      #   no caller is known, for example when the system cancelled the subscription.
      #
      #   @return [Dodopayments::Models::SubscriptionCancelledBy, nil]
      optional :cancelled_by, -> { Dodopayments::SubscriptionCancelledBy }, nil?: true

      # @!attribute collection_method
      #   How an invoice-led subscription collects each invoice. `null` for `normal`.
      #
      #   @return [Symbol, Dodopayments::Models::CollectionMethod, nil]
      optional :collection_method, enum: -> { Dodopayments::CollectionMethod }, nil?: true

      # @!attribute customer_business_name
      #   Business / legal name associated with the tax id (B2B). When set this is used on
      #   the invoice in place of the customer's personal name.
      #
      #   @return [String, nil]
      optional :customer_business_name, String, nil?: true

      # @!attribute discount_cycles_remaining
      #   DEPRECATED: Use discounts[].cycles_remaining instead.
      #
      #   @return [Integer, nil]
      optional :discount_cycles_remaining, Integer, nil?: true

      # @!attribute discount_id
      #   DEPRECATED: Use discounts instead.
      #
      #   @return [String, nil]
      optional :discount_id, String, nil?: true

      # @!attribute paused_at
      #   Timestamp when the subscription was paused, if it currently is (or is `OnHold`
      #   due to an unresolved pause settlement). `null` otherwise.
      #
      #   @return [Time, nil]
      optional :paused_at, Time, nil?: true

      # @!attribute payment_method_id
      #   Saved payment method id used for recurring charges
      #
      #   @return [String, nil]
      optional :payment_method_id, String, nil?: true

      # @!attribute payment_terms_days
      #   Days from the invoice date to the due date. `null` for `normal`.
      #
      #   @return [Integer, nil]
      optional :payment_terms_days, Integer, nil?: true

      # @!attribute product_name
      #   Name of the product associated with this subscription
      #
      #   @return [String, nil]
      optional :product_name, String, nil?: true

      # @!attribute resumes_at
      #   The date of the automatic resume of a paused subscription, or of a scheduled
      #   pause. `null` when the subscription has no resume date.
      #
      #   @return [Time, nil]
      optional :resumes_at, Time, nil?: true

      # @!attribute scheduled_change
      #   Scheduled plan change details, if any
      #
      #   @return [Dodopayments::Models::ScheduledPlanChange, nil]
      optional :scheduled_change, -> { Dodopayments::ScheduledPlanChange }, nil?: true

      # @!attribute tax_id
      #   Tax identifier provided for this subscription (if applicable)
      #
      #   @return [String, nil]
      optional :tax_id, String, nil?: true

      # @!attribute trial_amount
      #   Per-unit trial amount after discounts, snapshotted at subscription creation
      #   (price currency minor units, pre-quantity, pre-tax). Null for a free trial or no
      #   trial.
      #
      #   @return [Integer, nil]
      optional :trial_amount, Integer, nil?: true

      # @!attribute trial_end
      #   The time when the trial ends. While the trial runs, it is equal to
      #   `next_billing_date`. After the trial, it is the start of the first paid billing
      #   period, and it does not change. `null` when the subscription has no trial. A
      #   trial runs when `status` is `active` and `trial_end` is after the current time.
      #
      #   @return [Time, nil]
      optional :trial_end, Time, nil?: true

      # @!attribute trial_start
      #   The time when the trial started. This is the activation time of the
      #   subscription. `null` when the subscription has no trial.
      #
      #   @return [Time, nil]
      optional :trial_start, Time, nil?: true

      # @!attribute usage_threshold_amount
      #   When the unbilled usage reaches this amount, Dodo Payments charges the unbilled
      #   usage at once. Represented in the lowest denomination of the subscription
      #   currency. `null` when the subscription has no usage threshold.
      #
      #   @return [Integer, nil]
      optional :usage_threshold_amount, Integer, nil?: true

      # @!attribute usage_threshold_failure_action
      #   The subscription status after a failed threshold payment. `null` when the
      #   subscription has no usage threshold.
      #
      #   @return [Symbol, Dodopayments::Models::UsageThresholdFailureAction, nil]
      optional :usage_threshold_failure_action,
               enum: -> { Dodopayments::UsageThresholdFailureAction },
               nil?: true

      # @!method initialize(billing:, billing_mode:, cancel_at_next_billing_date:, created_at:, currency:, customer:, discounts:, has_payment_method:, metadata:, next_billing_date:, on_demand:, pause_at_next_billing_date:, payment_frequency_count:, payment_frequency_interval:, previous_billing_date:, product_id:, quantity:, recurring_pre_tax_amount:, status:, subscription_id:, subscription_period_count:, subscription_period_interval:, tax_inclusive:, trial_period_days:, trial_type:, cancelled_at: nil, cancelled_by: nil, collection_method: nil, customer_business_name: nil, discount_cycles_remaining: nil, discount_id: nil, paused_at: nil, payment_method_id: nil, payment_terms_days: nil, product_name: nil, resumes_at: nil, scheduled_change: nil, tax_id: nil, trial_amount: nil, trial_end: nil, trial_start: nil, usage_threshold_amount: nil, usage_threshold_failure_action: nil)
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::SubscriptionListResponse} for more details.
      #
      #   Response struct representing subscription details
      #
      #   @param billing [Dodopayments::Models::BillingAddress] Billing address details for payments
      #
      #   @param billing_mode [Symbol, Dodopayments::Models::SubscriptionListResponse::BillingMode] `invoice_led` when invoices bill the subscription. `normal` otherwise.
      #
      #   @param cancel_at_next_billing_date [Boolean] Indicates if the subscription will cancel at the next billing date
      #
      #   @param created_at [Time] Timestamp when the subscription was created
      #
      #   @param currency [Symbol, Dodopayments::Models::Currency] Currency used for the subscription payments
      #
      #   @param customer [Dodopayments::Models::CustomerLimitedDetails] Customer details associated with the subscription
      #
      #   @param discounts [Array<Dodopayments::Models::SubscriptionListResponse::Discount>] All stacked discounts applied, in order of application
      #
      #   @param has_payment_method [Boolean] Whether a payment method is on file. False while a card-optional
      #
      #   @param metadata [Hash{Symbol=>String, Float, Boolean}] Additional custom data associated with the subscription
      #
      #   @param next_billing_date [Time] Timestamp of the next scheduled billing. Indicates the end of current billing pe
      #
      #   @param on_demand [Boolean] Wether the subscription is on-demand or not
      #
      #   @param pause_at_next_billing_date [Boolean] Indicates if the subscription will pause at the next billing date
      #
      #   @param payment_frequency_count [Integer] Number of payment frequency intervals
      #
      #   @param payment_frequency_interval [Symbol, Dodopayments::Models::TimeInterval] Time interval for payment frequency (e.g. month, year)
      #
      #   @param previous_billing_date [Time] Timestamp of the last payment. Indicates the start of current billing period
      #
      #   @param product_id [String] Identifier of the product associated with this subscription
      #
      #   @param quantity [Integer] Number of units/items included in the subscription
      #
      #   @param recurring_pre_tax_amount [Integer] Amount charged before tax for each recurring payment in the currency's smallest
      #
      #   @param status [Symbol, Dodopayments::Models::SubscriptionStatus] Current status of the subscription
      #
      #   @param subscription_id [String] Unique identifier for the subscription
      #
      #   @param subscription_period_count [Integer] Number of subscription period intervals
      #
      #   @param subscription_period_interval [Symbol, Dodopayments::Models::TimeInterval] Time interval for the subscription period (e.g. month, year)
      #
      #   @param tax_inclusive [Boolean] Indicates if the recurring_pre_tax_amount is tax inclusive
      #
      #   @param trial_period_days [Integer] Number of days in the trial period (0 if no trial)
      #
      #   @param trial_type [Symbol, Dodopayments::Models::TrialType] The type of the trial. `none` when the subscription has no trial. An imported
      #
      #   @param cancelled_at [Time, nil] Cancelled timestamp if the subscription is cancelled
      #
      #   @param cancelled_by [Dodopayments::Models::SubscriptionCancelledBy, nil] The caller that cancelled the subscription or scheduled its cancel.
      #
      #   @param collection_method [Symbol, Dodopayments::Models::CollectionMethod, nil] How an invoice-led subscription collects each invoice. `null` for `normal`.
      #
      #   @param customer_business_name [String, nil] Business / legal name associated with the tax id (B2B). When set this is
      #
      #   @param discount_cycles_remaining [Integer, nil] DEPRECATED: Use discounts[].cycles_remaining instead.
      #
      #   @param discount_id [String, nil] DEPRECATED: Use discounts instead.
      #
      #   @param paused_at [Time, nil] Timestamp when the subscription was paused, if it currently is (or is
      #
      #   @param payment_method_id [String, nil] Saved payment method id used for recurring charges
      #
      #   @param payment_terms_days [Integer, nil] Days from the invoice date to the due date. `null` for `normal`.
      #
      #   @param product_name [String, nil] Name of the product associated with this subscription
      #
      #   @param resumes_at [Time, nil] The date of the automatic resume of a paused subscription, or of a scheduled pau
      #
      #   @param scheduled_change [Dodopayments::Models::ScheduledPlanChange, nil] Scheduled plan change details, if any
      #
      #   @param tax_id [String, nil] Tax identifier provided for this subscription (if applicable)
      #
      #   @param trial_amount [Integer, nil] Per-unit trial amount after discounts, snapshotted at subscription creation
      #
      #   @param trial_end [Time, nil] The time when the trial ends. While the trial runs, it is equal to `next_billing
      #
      #   @param trial_start [Time, nil] The time when the trial started. This is the activation time of the subscription
      #
      #   @param usage_threshold_amount [Integer, nil] When the unbilled usage reaches this amount, Dodo Payments charges the unbilled
      #
      #   @param usage_threshold_failure_action [Symbol, Dodopayments::Models::UsageThresholdFailureAction, nil] The subscription status after a failed threshold payment. `null` when the subscr

      # `invoice_led` when invoices bill the subscription. `normal` otherwise.
      #
      # @see Dodopayments::Models::SubscriptionListResponse#billing_mode
      module BillingMode
        extend Dodopayments::Internal::Type::Enum

        NORMAL = :normal
        INVOICE_LED = :invoice_led

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      class Discount < Dodopayments::Internal::Type::BaseModel
        # @!attribute discount_id
        #   The unique discount ID
        #
        #   @return [String]
        required :discount_id, String

        # @!attribute discount_cycles_remaining
        #   Remaining billing cycles for this discount on this subscription
        #
        #   @return [Integer, nil]
        optional :discount_cycles_remaining, Integer, nil?: true

        # @!method initialize(discount_id:, discount_cycles_remaining: nil)
        #   Lightweight discount info for list endpoints. Array order represents position
        #   (no explicit position field).
        #
        #   @param discount_id [String] The unique discount ID
        #
        #   @param discount_cycles_remaining [Integer, nil] Remaining billing cycles for this discount on this subscription
      end
    end
  end
end

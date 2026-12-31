# typed: strong

module Dodopayments
  module Models
    class SubscriptionListResponse < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::Models::SubscriptionListResponse,
            Dodopayments::Internal::AnyHash
          )
        end

      # Billing address details for payments
      sig { returns(Dodopayments::BillingAddress) }
      attr_reader :billing

      sig { params(billing: Dodopayments::BillingAddress::OrHash).void }
      attr_writer :billing

      # `invoice_led` when invoices bill the subscription. `normal` otherwise.
      sig do
        returns(
          Dodopayments::Models::SubscriptionListResponse::BillingMode::TaggedSymbol
        )
      end
      attr_accessor :billing_mode

      # Indicates if the subscription will cancel at the next billing date
      sig { returns(T::Boolean) }
      attr_accessor :cancel_at_next_billing_date

      # Timestamp when the subscription was created
      sig { returns(Time) }
      attr_accessor :created_at

      # Currency used for the subscription payments
      sig { returns(Dodopayments::Currency::TaggedSymbol) }
      attr_accessor :currency

      # Customer details associated with the subscription
      sig { returns(Dodopayments::CustomerLimitedDetails) }
      attr_reader :customer

      sig do
        params(customer: Dodopayments::CustomerLimitedDetails::OrHash).void
      end
      attr_writer :customer

      # All stacked discounts applied, in order of application
      sig do
        returns(
          T::Array[Dodopayments::Models::SubscriptionListResponse::Discount]
        )
      end
      attr_accessor :discounts

      # Whether a payment method is on file. False while a card-optional subscription
      # waits for the customer to add one.
      sig { returns(T::Boolean) }
      attr_accessor :has_payment_method

      # Additional custom data associated with the subscription
      sig { returns(T::Hash[Symbol, Dodopayments::MetadataItem::Variants]) }
      attr_accessor :metadata

      # Timestamp of the next scheduled billing. Indicates the end of current billing
      # period
      sig { returns(Time) }
      attr_accessor :next_billing_date

      # Wether the subscription is on-demand or not
      sig { returns(T::Boolean) }
      attr_accessor :on_demand

      # Indicates if the subscription will pause at the next billing date
      sig { returns(T::Boolean) }
      attr_accessor :pause_at_next_billing_date

      # Number of payment frequency intervals
      sig { returns(Integer) }
      attr_accessor :payment_frequency_count

      # Time interval for payment frequency (e.g. month, year)
      sig { returns(Dodopayments::TimeInterval::TaggedSymbol) }
      attr_accessor :payment_frequency_interval

      # Timestamp of the last payment. Indicates the start of current billing period
      sig { returns(Time) }
      attr_accessor :previous_billing_date

      # Identifier of the product associated with this subscription
      sig { returns(String) }
      attr_accessor :product_id

      # Number of units/items included in the subscription
      sig { returns(Integer) }
      attr_accessor :quantity

      # Amount charged before tax for each recurring payment in the currency's smallest
      # unit (cents for USD, yen for JPY, fils for KWD)
      sig { returns(Integer) }
      attr_accessor :recurring_pre_tax_amount

      # Current status of the subscription
      sig { returns(Dodopayments::SubscriptionStatus::TaggedSymbol) }
      attr_accessor :status

      # Unique identifier for the subscription
      sig { returns(String) }
      attr_accessor :subscription_id

      # Number of subscription period intervals
      sig { returns(Integer) }
      attr_accessor :subscription_period_count

      # Time interval for the subscription period (e.g. month, year)
      sig { returns(Dodopayments::TimeInterval::TaggedSymbol) }
      attr_accessor :subscription_period_interval

      # Indicates if the recurring_pre_tax_amount is tax inclusive
      sig { returns(T::Boolean) }
      attr_accessor :tax_inclusive

      # Number of days in the trial period (0 if no trial)
      sig { returns(Integer) }
      attr_accessor :trial_period_days

      # The type of the trial. `none` when the subscription has no trial. An imported
      # subscription shows `none`.
      sig { returns(Dodopayments::TrialType::TaggedSymbol) }
      attr_accessor :trial_type

      # Cancelled timestamp if the subscription is cancelled
      sig { returns(T.nilable(Time)) }
      attr_accessor :cancelled_at

      # The caller that cancelled the subscription or scheduled its cancel. `null` when
      # no caller is known, for example when the system cancelled the subscription.
      sig { returns(T.nilable(Dodopayments::SubscriptionCancelledBy)) }
      attr_reader :cancelled_by

      sig do
        params(
          cancelled_by: T.nilable(Dodopayments::SubscriptionCancelledBy::OrHash)
        ).void
      end
      attr_writer :cancelled_by

      # How an invoice-led subscription collects each invoice. `null` for `normal`.
      sig { returns(T.nilable(Dodopayments::CollectionMethod::TaggedSymbol)) }
      attr_accessor :collection_method

      # Business / legal name associated with the tax id (B2B). When set this is used on
      # the invoice in place of the customer's personal name.
      sig { returns(T.nilable(String)) }
      attr_accessor :customer_business_name

      # DEPRECATED: Use discounts[].cycles_remaining instead.
      sig { returns(T.nilable(Integer)) }
      attr_accessor :discount_cycles_remaining

      # DEPRECATED: Use discounts instead.
      sig { returns(T.nilable(String)) }
      attr_accessor :discount_id

      # Timestamp when the subscription was paused, if it currently is (or is `OnHold`
      # due to an unresolved pause settlement). `null` otherwise.
      sig { returns(T.nilable(Time)) }
      attr_accessor :paused_at

      # Saved payment method id used for recurring charges
      sig { returns(T.nilable(String)) }
      attr_accessor :payment_method_id

      # Days from the invoice date to the due date. `null` for `normal`.
      sig { returns(T.nilable(Integer)) }
      attr_accessor :payment_terms_days

      # Name of the product associated with this subscription
      sig { returns(T.nilable(String)) }
      attr_accessor :product_name

      # The date of the automatic resume of a paused subscription, or of a scheduled
      # pause. `null` when the subscription has no resume date.
      sig { returns(T.nilable(Time)) }
      attr_accessor :resumes_at

      # Scheduled plan change details, if any
      sig { returns(T.nilable(Dodopayments::ScheduledPlanChange)) }
      attr_reader :scheduled_change

      sig do
        params(
          scheduled_change: T.nilable(Dodopayments::ScheduledPlanChange::OrHash)
        ).void
      end
      attr_writer :scheduled_change

      # Tax identifier provided for this subscription (if applicable)
      sig { returns(T.nilable(String)) }
      attr_accessor :tax_id

      # Per-unit trial amount after discounts, snapshotted at subscription creation
      # (price currency minor units, pre-quantity, pre-tax). Null for a free trial or no
      # trial.
      sig { returns(T.nilable(Integer)) }
      attr_accessor :trial_amount

      # The time when the trial ends. While the trial runs, it is equal to
      # `next_billing_date`. After the trial, it is the start of the first paid billing
      # period, and it does not change. `null` when the subscription has no trial. A
      # trial runs when `status` is `active` and `trial_end` is after the current time.
      sig { returns(T.nilable(Time)) }
      attr_accessor :trial_end

      # The time when the trial started. This is the activation time of the
      # subscription. `null` when the subscription has no trial.
      sig { returns(T.nilable(Time)) }
      attr_accessor :trial_start

      # When the unbilled usage reaches this amount, Dodo Payments charges the unbilled
      # usage at once. Represented in the lowest denomination of the subscription
      # currency. `null` when the subscription has no usage threshold.
      sig { returns(T.nilable(Integer)) }
      attr_accessor :usage_threshold_amount

      # The subscription status after a failed threshold payment. `null` when the
      # subscription has no usage threshold.
      sig do
        returns(
          T.nilable(Dodopayments::UsageThresholdFailureAction::TaggedSymbol)
        )
      end
      attr_accessor :usage_threshold_failure_action

      # Response struct representing subscription details
      sig do
        params(
          billing: Dodopayments::BillingAddress::OrHash,
          billing_mode:
            Dodopayments::Models::SubscriptionListResponse::BillingMode::OrSymbol,
          cancel_at_next_billing_date: T::Boolean,
          created_at: Time,
          currency: Dodopayments::Currency::OrSymbol,
          customer: Dodopayments::CustomerLimitedDetails::OrHash,
          discounts:
            T::Array[
              Dodopayments::Models::SubscriptionListResponse::Discount::OrHash
            ],
          has_payment_method: T::Boolean,
          metadata: T::Hash[Symbol, Dodopayments::MetadataItem::Variants],
          next_billing_date: Time,
          on_demand: T::Boolean,
          pause_at_next_billing_date: T::Boolean,
          payment_frequency_count: Integer,
          payment_frequency_interval: Dodopayments::TimeInterval::OrSymbol,
          previous_billing_date: Time,
          product_id: String,
          quantity: Integer,
          recurring_pre_tax_amount: Integer,
          status: Dodopayments::SubscriptionStatus::OrSymbol,
          subscription_id: String,
          subscription_period_count: Integer,
          subscription_period_interval: Dodopayments::TimeInterval::OrSymbol,
          tax_inclusive: T::Boolean,
          trial_period_days: Integer,
          trial_type: Dodopayments::TrialType::OrSymbol,
          cancelled_at: T.nilable(Time),
          cancelled_by:
            T.nilable(Dodopayments::SubscriptionCancelledBy::OrHash),
          collection_method:
            T.nilable(Dodopayments::CollectionMethod::OrSymbol),
          customer_business_name: T.nilable(String),
          discount_cycles_remaining: T.nilable(Integer),
          discount_id: T.nilable(String),
          paused_at: T.nilable(Time),
          payment_method_id: T.nilable(String),
          payment_terms_days: T.nilable(Integer),
          product_name: T.nilable(String),
          resumes_at: T.nilable(Time),
          scheduled_change:
            T.nilable(Dodopayments::ScheduledPlanChange::OrHash),
          tax_id: T.nilable(String),
          trial_amount: T.nilable(Integer),
          trial_end: T.nilable(Time),
          trial_start: T.nilable(Time),
          usage_threshold_amount: T.nilable(Integer),
          usage_threshold_failure_action:
            T.nilable(Dodopayments::UsageThresholdFailureAction::OrSymbol)
        ).returns(T.attached_class)
      end
      def self.new(
        # Billing address details for payments
        billing:,
        # `invoice_led` when invoices bill the subscription. `normal` otherwise.
        billing_mode:,
        # Indicates if the subscription will cancel at the next billing date
        cancel_at_next_billing_date:,
        # Timestamp when the subscription was created
        created_at:,
        # Currency used for the subscription payments
        currency:,
        # Customer details associated with the subscription
        customer:,
        # All stacked discounts applied, in order of application
        discounts:,
        # Whether a payment method is on file. False while a card-optional subscription
        # waits for the customer to add one.
        has_payment_method:,
        # Additional custom data associated with the subscription
        metadata:,
        # Timestamp of the next scheduled billing. Indicates the end of current billing
        # period
        next_billing_date:,
        # Wether the subscription is on-demand or not
        on_demand:,
        # Indicates if the subscription will pause at the next billing date
        pause_at_next_billing_date:,
        # Number of payment frequency intervals
        payment_frequency_count:,
        # Time interval for payment frequency (e.g. month, year)
        payment_frequency_interval:,
        # Timestamp of the last payment. Indicates the start of current billing period
        previous_billing_date:,
        # Identifier of the product associated with this subscription
        product_id:,
        # Number of units/items included in the subscription
        quantity:,
        # Amount charged before tax for each recurring payment in the currency's smallest
        # unit (cents for USD, yen for JPY, fils for KWD)
        recurring_pre_tax_amount:,
        # Current status of the subscription
        status:,
        # Unique identifier for the subscription
        subscription_id:,
        # Number of subscription period intervals
        subscription_period_count:,
        # Time interval for the subscription period (e.g. month, year)
        subscription_period_interval:,
        # Indicates if the recurring_pre_tax_amount is tax inclusive
        tax_inclusive:,
        # Number of days in the trial period (0 if no trial)
        trial_period_days:,
        # The type of the trial. `none` when the subscription has no trial. An imported
        # subscription shows `none`.
        trial_type:,
        # Cancelled timestamp if the subscription is cancelled
        cancelled_at: nil,
        # The caller that cancelled the subscription or scheduled its cancel. `null` when
        # no caller is known, for example when the system cancelled the subscription.
        cancelled_by: nil,
        # How an invoice-led subscription collects each invoice. `null` for `normal`.
        collection_method: nil,
        # Business / legal name associated with the tax id (B2B). When set this is used on
        # the invoice in place of the customer's personal name.
        customer_business_name: nil,
        # DEPRECATED: Use discounts[].cycles_remaining instead.
        discount_cycles_remaining: nil,
        # DEPRECATED: Use discounts instead.
        discount_id: nil,
        # Timestamp when the subscription was paused, if it currently is (or is `OnHold`
        # due to an unresolved pause settlement). `null` otherwise.
        paused_at: nil,
        # Saved payment method id used for recurring charges
        payment_method_id: nil,
        # Days from the invoice date to the due date. `null` for `normal`.
        payment_terms_days: nil,
        # Name of the product associated with this subscription
        product_name: nil,
        # The date of the automatic resume of a paused subscription, or of a scheduled
        # pause. `null` when the subscription has no resume date.
        resumes_at: nil,
        # Scheduled plan change details, if any
        scheduled_change: nil,
        # Tax identifier provided for this subscription (if applicable)
        tax_id: nil,
        # Per-unit trial amount after discounts, snapshotted at subscription creation
        # (price currency minor units, pre-quantity, pre-tax). Null for a free trial or no
        # trial.
        trial_amount: nil,
        # The time when the trial ends. While the trial runs, it is equal to
        # `next_billing_date`. After the trial, it is the start of the first paid billing
        # period, and it does not change. `null` when the subscription has no trial. A
        # trial runs when `status` is `active` and `trial_end` is after the current time.
        trial_end: nil,
        # The time when the trial started. This is the activation time of the
        # subscription. `null` when the subscription has no trial.
        trial_start: nil,
        # When the unbilled usage reaches this amount, Dodo Payments charges the unbilled
        # usage at once. Represented in the lowest denomination of the subscription
        # currency. `null` when the subscription has no usage threshold.
        usage_threshold_amount: nil,
        # The subscription status after a failed threshold payment. `null` when the
        # subscription has no usage threshold.
        usage_threshold_failure_action: nil
      )
      end

      sig do
        override.returns(
          {
            billing: Dodopayments::BillingAddress,
            billing_mode:
              Dodopayments::Models::SubscriptionListResponse::BillingMode::TaggedSymbol,
            cancel_at_next_billing_date: T::Boolean,
            created_at: Time,
            currency: Dodopayments::Currency::TaggedSymbol,
            customer: Dodopayments::CustomerLimitedDetails,
            discounts:
              T::Array[
                Dodopayments::Models::SubscriptionListResponse::Discount
              ],
            has_payment_method: T::Boolean,
            metadata: T::Hash[Symbol, Dodopayments::MetadataItem::Variants],
            next_billing_date: Time,
            on_demand: T::Boolean,
            pause_at_next_billing_date: T::Boolean,
            payment_frequency_count: Integer,
            payment_frequency_interval:
              Dodopayments::TimeInterval::TaggedSymbol,
            previous_billing_date: Time,
            product_id: String,
            quantity: Integer,
            recurring_pre_tax_amount: Integer,
            status: Dodopayments::SubscriptionStatus::TaggedSymbol,
            subscription_id: String,
            subscription_period_count: Integer,
            subscription_period_interval:
              Dodopayments::TimeInterval::TaggedSymbol,
            tax_inclusive: T::Boolean,
            trial_period_days: Integer,
            trial_type: Dodopayments::TrialType::TaggedSymbol,
            cancelled_at: T.nilable(Time),
            cancelled_by: T.nilable(Dodopayments::SubscriptionCancelledBy),
            collection_method:
              T.nilable(Dodopayments::CollectionMethod::TaggedSymbol),
            customer_business_name: T.nilable(String),
            discount_cycles_remaining: T.nilable(Integer),
            discount_id: T.nilable(String),
            paused_at: T.nilable(Time),
            payment_method_id: T.nilable(String),
            payment_terms_days: T.nilable(Integer),
            product_name: T.nilable(String),
            resumes_at: T.nilable(Time),
            scheduled_change: T.nilable(Dodopayments::ScheduledPlanChange),
            tax_id: T.nilable(String),
            trial_amount: T.nilable(Integer),
            trial_end: T.nilable(Time),
            trial_start: T.nilable(Time),
            usage_threshold_amount: T.nilable(Integer),
            usage_threshold_failure_action:
              T.nilable(Dodopayments::UsageThresholdFailureAction::TaggedSymbol)
          }
        )
      end
      def to_hash
      end

      # `invoice_led` when invoices bill the subscription. `normal` otherwise.
      module BillingMode
        extend Dodopayments::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(
              Symbol,
              Dodopayments::Models::SubscriptionListResponse::BillingMode
            )
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        NORMAL =
          T.let(
            :normal,
            Dodopayments::Models::SubscriptionListResponse::BillingMode::TaggedSymbol
          )
        INVOICE_LED =
          T.let(
            :invoice_led,
            Dodopayments::Models::SubscriptionListResponse::BillingMode::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Dodopayments::Models::SubscriptionListResponse::BillingMode::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      class Discount < Dodopayments::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::Models::SubscriptionListResponse::Discount,
              Dodopayments::Internal::AnyHash
            )
          end

        # The unique discount ID
        sig { returns(String) }
        attr_accessor :discount_id

        # Remaining billing cycles for this discount on this subscription
        sig { returns(T.nilable(Integer)) }
        attr_accessor :discount_cycles_remaining

        # Lightweight discount info for list endpoints. Array order represents position
        # (no explicit position field).
        sig do
          params(
            discount_id: String,
            discount_cycles_remaining: T.nilable(Integer)
          ).returns(T.attached_class)
        end
        def self.new(
          # The unique discount ID
          discount_id:,
          # Remaining billing cycles for this discount on this subscription
          discount_cycles_remaining: nil
        )
        end

        sig do
          override.returns(
            {
              discount_id: String,
              discount_cycles_remaining: T.nilable(Integer)
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end

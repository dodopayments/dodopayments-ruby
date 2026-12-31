# typed: strong

module Dodopayments
  module Models
    class SubscriptionUpdateParams < Dodopayments::Internal::Type::BaseModel
      extend Dodopayments::Internal::Type::RequestParameters::Converter
      include Dodopayments::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::SubscriptionUpdateParams,
            Dodopayments::Internal::AnyHash
          )
        end

      sig { returns(String) }
      attr_accessor :subscription_id

      sig { returns(T.nilable(Dodopayments::BillingAddress)) }
      attr_reader :billing

      sig do
        params(billing: T.nilable(Dodopayments::BillingAddress::OrHash)).void
      end
      attr_writer :billing

      # When set, the subscription will remain active until the end of billing period
      #
      # An on-demand subscription has no next billing date. For it, `true` fails with
      # 400, unless the same request sends `disable_on_demand`. `false` removes a
      # scheduled cancel. To cancel an on-demand subscription now, send
      # `status: cancelled`.
      sig { returns(T.nilable(T::Boolean)) }
      attr_accessor :cancel_at_next_billing_date

      sig do
        returns(
          T.nilable(
            Dodopayments::SubscriptionUpdateParams::CancelReason::OrSymbol
          )
        )
      end
      attr_accessor :cancel_reason

      # Free-text cancellation comment (only valid when cancelling or scheduling
      # cancellation).
      sig { returns(T.nilable(String)) }
      attr_accessor :cancellation_comment

      # Customer-supplied churn reason (only valid when cancelling or scheduling
      # cancellation).
      sig { returns(T.nilable(Dodopayments::CancellationFeedback::OrSymbol)) }
      attr_accessor :cancellation_feedback

      # Update credit entitlement cart settings
      sig do
        returns(
          T.nilable(
            T::Array[
              Dodopayments::SubscriptionUpdateParams::CreditEntitlementCart
            ]
          )
        )
      end
      attr_accessor :credit_entitlement_cart

      # Optional business / legal name associated with the tax id. When provided
      # together with a valid tax id for a B2B subscription, this name is rendered on
      # the invoice instead of the customer's personal name. Send `null` to explicitly
      # clear the business name.
      sig { returns(T.nilable(String)) }
      attr_accessor :customer_business_name

      sig { returns(T.nilable(String)) }
      attr_accessor :customer_name

      sig do
        returns(
          T.nilable(Dodopayments::SubscriptionUpdateParams::DisableOnDemand)
        )
      end
      attr_reader :disable_on_demand

      sig do
        params(
          disable_on_demand:
            T.nilable(
              Dodopayments::SubscriptionUpdateParams::DisableOnDemand::OrHash
            )
        ).void
      end
      attr_writer :disable_on_demand

      # Arbitrary key-value metadata. Values can be string, integer, number, or boolean.
      sig do
        returns(
          T.nilable(T::Hash[Symbol, Dodopayments::MetadataItem::Variants])
        )
      end
      attr_accessor :metadata

      sig { returns(T.nilable(Time)) }
      attr_accessor :next_billing_date

      # Removed. Use `status: paused` to pause and `status: active` to resume. This
      # field always fails with 422, so a caller still on it gets a loud error instead
      # of a silent no-op.
      sig { returns(T.nilable(T::Boolean)) }
      attr_accessor :pause

      # `true` pauses the subscription at `next_billing_date`, the end of the paid
      # period. `false` removes the scheduled pause and its resume date. Send it alone,
      # or with `resumes_at`.
      sig { returns(T.nilable(T::Boolean)) }
      attr_accessor :pause_at_next_billing_date

      # The date of the automatic resume. On the resume date, the subscription becomes
      # `active` again and starts a new period. `null` removes the date. No field keeps
      # the current value.
      #
      # Send it with `pause_at_next_billing_date: true`, with `status: paused`, or alone
      # for a subscription that is paused or has a scheduled pause.
      sig { returns(T.nilable(Time)) }
      attr_accessor :resumes_at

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
      sig { returns(T.nilable(Dodopayments::SubscriptionStatus::OrSymbol)) }
      attr_accessor :status

      # New number of `subscription_period_interval` units the subscription entitlement
      # should span. Used together with `subscription_period_interval` to extend the
      # subscription period. The resulting period must not be shorter than the current
      # one (this endpoint only extends).
      sig { returns(T.nilable(Integer)) }
      attr_accessor :subscription_period_count

      # New interval unit for the subscription period. When changing the period, this
      # may be supplied alongside `subscription_period_count`; if omitted the existing
      # interval is retained.
      sig { returns(T.nilable(Dodopayments::TimeInterval::OrSymbol)) }
      attr_accessor :subscription_period_interval

      sig { returns(T.nilable(String)) }
      attr_accessor :tax_id

      # When the unbilled usage reaches this amount, Dodo Payments charges the unbilled
      # usage at once. Represented in the lowest denomination of the subscription
      # currency. `null` removes the usage threshold. No field keeps the current value.
      sig { returns(T.nilable(Integer)) }
      attr_accessor :usage_threshold_amount

      # The subscription status after a failed threshold payment. The subscription must
      # have a usage threshold. No field keeps the current value.
      sig do
        returns(T.nilable(Dodopayments::UsageThresholdFailureAction::OrSymbol))
      end
      attr_accessor :usage_threshold_failure_action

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
        ).returns(T.attached_class)
      end
      def self.new(
        subscription_id:,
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
        override.returns(
          {
            subscription_id: String,
            billing: T.nilable(Dodopayments::BillingAddress),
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
                  Dodopayments::SubscriptionUpdateParams::CreditEntitlementCart
                ]
              ),
            customer_business_name: T.nilable(String),
            customer_name: T.nilable(String),
            disable_on_demand:
              T.nilable(
                Dodopayments::SubscriptionUpdateParams::DisableOnDemand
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
            request_options: Dodopayments::RequestOptions
          }
        )
      end
      def to_hash
      end

      module CancelReason
        extend Dodopayments::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Dodopayments::SubscriptionUpdateParams::CancelReason)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        CANCELLED_BY_CUSTOMER =
          T.let(
            :cancelled_by_customer,
            Dodopayments::SubscriptionUpdateParams::CancelReason::TaggedSymbol
          )
        CANCELLED_BY_MERCHANT =
          T.let(
            :cancelled_by_merchant,
            Dodopayments::SubscriptionUpdateParams::CancelReason::TaggedSymbol
          )
        CANCELLED_BY_MERCHANT_SEND_DUNNING =
          T.let(
            :cancelled_by_merchant_send_dunning,
            Dodopayments::SubscriptionUpdateParams::CancelReason::TaggedSymbol
          )
        CANCELLED_BY_MERCHANT_GRACE_PERIOD_EXPIRED =
          T.let(
            :cancelled_by_merchant_grace_period_expired,
            Dodopayments::SubscriptionUpdateParams::CancelReason::TaggedSymbol
          )
        DODO_TEAM =
          T.let(
            :dodo_team,
            Dodopayments::SubscriptionUpdateParams::CancelReason::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Dodopayments::SubscriptionUpdateParams::CancelReason::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      class CreditEntitlementCart < Dodopayments::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::SubscriptionUpdateParams::CreditEntitlementCart,
              Dodopayments::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :credit_entitlement_id

        # Auto top-up settings of this credit entitlement on the subscription. The object
        # replaces all 4 settings.
        sig { returns(T.nilable(Dodopayments::AutoTopUpRequest)) }
        attr_reader :auto_top_up

        sig do
          params(
            auto_top_up: T.nilable(Dodopayments::AutoTopUpRequest::OrHash)
          ).void
        end
        attr_writer :auto_top_up

        sig { returns(T.nilable(String)) }
        attr_accessor :credits_amount

        # The number of days until the credits of each new grant expire. On a row with
        # `expires_at_renewal`, the credits also expire at the next renewal or plan
        # change. The earlier time applies.
        sig { returns(T.nilable(Integer)) }
        attr_accessor :expires_after_days

        sig { returns(T.nilable(Integer)) }
        attr_accessor :low_balance_threshold_percent

        sig { returns(T.nilable(Integer)) }
        attr_accessor :max_rollover_count

        sig { returns(T.nilable(T::Boolean)) }
        attr_accessor :overage_enabled

        sig { returns(T.nilable(String)) }
        attr_accessor :overage_limit

        sig { returns(T.nilable(T::Boolean)) }
        attr_accessor :rollover_enabled

        sig { returns(T.nilable(Integer)) }
        attr_accessor :rollover_percentage

        sig { returns(T.nilable(Integer)) }
        attr_accessor :rollover_timeframe_count

        # Unit of a duration count (e.g. license-key validity period).
        sig { returns(T.nilable(Dodopayments::TimeInterval::OrSymbol)) }
        attr_accessor :rollover_timeframe_interval

        sig do
          params(
            credit_entitlement_id: String,
            auto_top_up: T.nilable(Dodopayments::AutoTopUpRequest::OrHash),
            credits_amount: T.nilable(String),
            expires_after_days: T.nilable(Integer),
            low_balance_threshold_percent: T.nilable(Integer),
            max_rollover_count: T.nilable(Integer),
            overage_enabled: T.nilable(T::Boolean),
            overage_limit: T.nilable(String),
            rollover_enabled: T.nilable(T::Boolean),
            rollover_percentage: T.nilable(Integer),
            rollover_timeframe_count: T.nilable(Integer),
            rollover_timeframe_interval:
              T.nilable(Dodopayments::TimeInterval::OrSymbol)
          ).returns(T.attached_class)
        end
        def self.new(
          credit_entitlement_id:,
          # Auto top-up settings of this credit entitlement on the subscription. The object
          # replaces all 4 settings.
          auto_top_up: nil,
          credits_amount: nil,
          # The number of days until the credits of each new grant expire. On a row with
          # `expires_at_renewal`, the credits also expire at the next renewal or plan
          # change. The earlier time applies.
          expires_after_days: nil,
          low_balance_threshold_percent: nil,
          max_rollover_count: nil,
          overage_enabled: nil,
          overage_limit: nil,
          rollover_enabled: nil,
          rollover_percentage: nil,
          rollover_timeframe_count: nil,
          # Unit of a duration count (e.g. license-key validity period).
          rollover_timeframe_interval: nil
        )
        end

        sig do
          override.returns(
            {
              credit_entitlement_id: String,
              auto_top_up: T.nilable(Dodopayments::AutoTopUpRequest),
              credits_amount: T.nilable(String),
              expires_after_days: T.nilable(Integer),
              low_balance_threshold_percent: T.nilable(Integer),
              max_rollover_count: T.nilable(Integer),
              overage_enabled: T.nilable(T::Boolean),
              overage_limit: T.nilable(String),
              rollover_enabled: T.nilable(T::Boolean),
              rollover_percentage: T.nilable(Integer),
              rollover_timeframe_count: T.nilable(Integer),
              rollover_timeframe_interval:
                T.nilable(Dodopayments::TimeInterval::OrSymbol)
            }
          )
        end
        def to_hash
        end
      end

      class DisableOnDemand < Dodopayments::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::SubscriptionUpdateParams::DisableOnDemand,
              Dodopayments::Internal::AnyHash
            )
          end

        sig { returns(Time) }
        attr_accessor :next_billing_date

        sig { params(next_billing_date: Time).returns(T.attached_class) }
        def self.new(next_billing_date:)
        end

        sig { override.returns({ next_billing_date: Time }) }
        def to_hash
        end
      end
    end
  end
end

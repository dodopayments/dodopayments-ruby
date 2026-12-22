# typed: strong

module Dodopayments
  module Models
    class WebhookPayload < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Dodopayments::WebhookPayload, Dodopayments::Internal::AnyHash)
        end

      sig { returns(String) }
      attr_accessor :business_id

      # The latest data at the time of delivery attempt
      sig do
        returns(
          T.any(
            Dodopayments::WebhookPayload::Data::Payment,
            Dodopayments::WebhookPayload::Data::Subscription,
            Dodopayments::WebhookPayload::Data::Refund,
            Dodopayments::WebhookPayload::Data::Dispute,
            Dodopayments::WebhookPayload::Data::LicenseKey,
            Dodopayments::WebhookPayload::Data::Payout,
            Dodopayments::WebhookPayload::Data::CreditLedgerEntry,
            Dodopayments::WebhookPayload::Data::CreditBalanceLow,
            Dodopayments::WebhookPayload::Data::CreditAutoTopUp,
            Dodopayments::WebhookPayload::Data::AbandonedCheckout,
            Dodopayments::WebhookPayload::Data::DunningAttempt,
            Dodopayments::WebhookPayload::Data::EntitlementGrant,
            Dodopayments::WebhookPayload::Data::Invoice,
            Dodopayments::WebhookPayload::Data::CheckoutSessionBlocked,
            Dodopayments::WebhookPayload::Data::CheckoutSession,
            Dodopayments::WebhookPayload::Data::Customer,
            Dodopayments::WebhookPayload::Data::Product,
            Dodopayments::WebhookPayload::Data::Discount
          )
        )
      end
      attr_accessor :data

      # The timestamp of when the event occurred (not necessarily the same of when it
      # was delivered)
      sig { returns(Time) }
      attr_accessor :timestamp

      # Event types for Dodo events
      sig { returns(Dodopayments::WebhookEventType::OrSymbol) }
      attr_accessor :type

      sig do
        params(
          business_id: String,
          data:
            T.any(
              Dodopayments::WebhookPayload::Data::Payment::OrHash,
              Dodopayments::WebhookPayload::Data::Subscription::OrHash,
              Dodopayments::WebhookPayload::Data::Refund::OrHash,
              Dodopayments::WebhookPayload::Data::Dispute::OrHash,
              Dodopayments::WebhookPayload::Data::LicenseKey::OrHash,
              Dodopayments::WebhookPayload::Data::Payout::OrHash,
              Dodopayments::WebhookPayload::Data::CreditLedgerEntry::OrHash,
              Dodopayments::WebhookPayload::Data::CreditBalanceLow::OrHash,
              Dodopayments::WebhookPayload::Data::CreditAutoTopUp::OrHash,
              Dodopayments::WebhookPayload::Data::AbandonedCheckout::OrHash,
              Dodopayments::WebhookPayload::Data::DunningAttempt::OrHash,
              Dodopayments::WebhookPayload::Data::EntitlementGrant::OrHash,
              Dodopayments::WebhookPayload::Data::Invoice::OrHash,
              Dodopayments::WebhookPayload::Data::CheckoutSessionBlocked::OrHash,
              Dodopayments::WebhookPayload::Data::CheckoutSession::OrHash,
              Dodopayments::WebhookPayload::Data::Customer::OrHash,
              Dodopayments::WebhookPayload::Data::Product::OrHash,
              Dodopayments::WebhookPayload::Data::Discount::OrHash
            ),
          timestamp: Time,
          type: Dodopayments::WebhookEventType::OrSymbol
        ).returns(T.attached_class)
      end
      def self.new(
        business_id:,
        # The latest data at the time of delivery attempt
        data:,
        # The timestamp of when the event occurred (not necessarily the same of when it
        # was delivered)
        timestamp:,
        # Event types for Dodo events
        type:
      )
      end

      sig do
        override.returns(
          {
            business_id: String,
            data:
              T.any(
                Dodopayments::WebhookPayload::Data::Payment,
                Dodopayments::WebhookPayload::Data::Subscription,
                Dodopayments::WebhookPayload::Data::Refund,
                Dodopayments::WebhookPayload::Data::Dispute,
                Dodopayments::WebhookPayload::Data::LicenseKey,
                Dodopayments::WebhookPayload::Data::Payout,
                Dodopayments::WebhookPayload::Data::CreditLedgerEntry,
                Dodopayments::WebhookPayload::Data::CreditBalanceLow,
                Dodopayments::WebhookPayload::Data::CreditAutoTopUp,
                Dodopayments::WebhookPayload::Data::AbandonedCheckout,
                Dodopayments::WebhookPayload::Data::DunningAttempt,
                Dodopayments::WebhookPayload::Data::EntitlementGrant,
                Dodopayments::WebhookPayload::Data::Invoice,
                Dodopayments::WebhookPayload::Data::CheckoutSessionBlocked,
                Dodopayments::WebhookPayload::Data::CheckoutSession,
                Dodopayments::WebhookPayload::Data::Customer,
                Dodopayments::WebhookPayload::Data::Product,
                Dodopayments::WebhookPayload::Data::Discount
              ),
            timestamp: Time,
            type: Dodopayments::WebhookEventType::OrSymbol
          }
        )
      end
      def to_hash
      end

      # The latest data at the time of delivery attempt
      module Data
        extend Dodopayments::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(
              Dodopayments::WebhookPayload::Data::Payment,
              Dodopayments::WebhookPayload::Data::Subscription,
              Dodopayments::WebhookPayload::Data::Refund,
              Dodopayments::WebhookPayload::Data::Dispute,
              Dodopayments::WebhookPayload::Data::LicenseKey,
              Dodopayments::WebhookPayload::Data::Payout,
              Dodopayments::WebhookPayload::Data::CreditLedgerEntry,
              Dodopayments::WebhookPayload::Data::CreditBalanceLow,
              Dodopayments::WebhookPayload::Data::CreditAutoTopUp,
              Dodopayments::WebhookPayload::Data::AbandonedCheckout,
              Dodopayments::WebhookPayload::Data::DunningAttempt,
              Dodopayments::WebhookPayload::Data::EntitlementGrant,
              Dodopayments::WebhookPayload::Data::Invoice,
              Dodopayments::WebhookPayload::Data::CheckoutSessionBlocked,
              Dodopayments::WebhookPayload::Data::CheckoutSession,
              Dodopayments::WebhookPayload::Data::Customer,
              Dodopayments::WebhookPayload::Data::Product,
              Dodopayments::WebhookPayload::Data::Discount
            )
          end

        class Payment < Dodopayments::Models::Payment
          OrHash =
            T.type_alias do
              T.any(
                Dodopayments::WebhookPayload::Data::Payment,
                Dodopayments::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :payload_type

          sig { params(payload_type: Symbol).returns(T.attached_class) }
          def self.new(payload_type: :Payment)
          end

          sig { override.returns({ payload_type: Symbol }) }
          def to_hash
          end
        end

        class Subscription < Dodopayments::Models::Subscription
          OrHash =
            T.type_alias do
              T.any(
                Dodopayments::WebhookPayload::Data::Subscription,
                Dodopayments::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :payload_type

          # Time when the grace period ends. The subscription moves to `on_hold` or to
          # `cancelled` at this time.
          #
          # Read in the same query as the rest of the payload, so it always comes from the
          # row snapshot that produced `status`. It is set whenever the subscription sits in
          # a window at that moment. A delayed event of another type therefore carries the
          # deadline too, next to a `past_due` status.
          sig { returns(T.nilable(Time)) }
          attr_accessor :past_due_ends_at

          # Identifier of the payment that caused this event. It is set only for
          # `subscription.renewed`. It is null for all other subscription events.
          sig { returns(T.nilable(String)) }
          attr_accessor :payment_id

          # Response struct representing subscription details
          sig do
            params(
              past_due_ends_at: T.nilable(Time),
              payment_id: T.nilable(String),
              payload_type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Time when the grace period ends. The subscription moves to `on_hold` or to
            # `cancelled` at this time.
            #
            # Read in the same query as the rest of the payload, so it always comes from the
            # row snapshot that produced `status`. It is set whenever the subscription sits in
            # a window at that moment. A delayed event of another type therefore carries the
            # deadline too, next to a `past_due` status.
            past_due_ends_at: nil,
            # Identifier of the payment that caused this event. It is set only for
            # `subscription.renewed`. It is null for all other subscription events.
            payment_id: nil,
            payload_type: :Subscription
          )
          end

          sig do
            override.returns(
              {
                payload_type: Symbol,
                past_due_ends_at: T.nilable(Time),
                payment_id: T.nilable(String)
              }
            )
          end
          def to_hash
          end
        end

        class Refund < Dodopayments::Models::Refund
          OrHash =
            T.type_alias do
              T.any(
                Dodopayments::WebhookPayload::Data::Refund,
                Dodopayments::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :payload_type

          sig { params(payload_type: Symbol).returns(T.attached_class) }
          def self.new(payload_type: :Refund)
          end

          sig { override.returns({ payload_type: Symbol }) }
          def to_hash
          end
        end

        class Dispute < Dodopayments::Models::GetDispute
          OrHash =
            T.type_alias do
              T.any(
                Dodopayments::WebhookPayload::Data::Dispute,
                Dodopayments::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :payload_type

          sig { params(payload_type: Symbol).returns(T.attached_class) }
          def self.new(payload_type: :Dispute)
          end

          sig { override.returns({ payload_type: Symbol }) }
          def to_hash
          end
        end

        class LicenseKey < Dodopayments::Models::LicenseKey
          OrHash =
            T.type_alias do
              T.any(
                Dodopayments::WebhookPayload::Data::LicenseKey,
                Dodopayments::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :payload_type

          sig { params(payload_type: Symbol).returns(T.attached_class) }
          def self.new(payload_type: :LicenseKey)
          end

          sig { override.returns({ payload_type: Symbol }) }
          def to_hash
          end
        end

        class Payout < Dodopayments::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Dodopayments::WebhookPayload::Data::Payout,
                Dodopayments::Internal::AnyHash
              )
            end

          # The total amount of the payout.
          sig { returns(Integer) }
          attr_accessor :amount

          # The unique identifier of the business associated with the payout.
          sig { returns(String) }
          attr_accessor :business_id

          # The total value of chargebacks associated with the payout.
          sig { returns(Integer) }
          attr_accessor :chargebacks

          # The timestamp when the payout was created, in UTC.
          sig { returns(Time) }
          attr_accessor :created_at

          # The currency of the payout, represented as an ISO 4217 currency code.
          sig { returns(Dodopayments::Currency::OrSymbol) }
          attr_accessor :currency

          # The fee charged for processing the payout.
          sig { returns(Integer) }
          attr_accessor :fee

          sig { returns(Symbol) }
          attr_accessor :payload_type

          # The payment method used for the payout (e.g., bank transfer, card, etc.).
          sig { returns(String) }
          attr_accessor :payment_method

          # The unique identifier of the payout.
          sig { returns(String) }
          attr_accessor :payout_id

          # The total value of refunds associated with the payout.
          sig { returns(Integer) }
          attr_accessor :refunds

          # The current status of the payout.
          sig do
            returns(
              Dodopayments::WebhookPayload::Data::Payout::Status::OrSymbol
            )
          end
          attr_accessor :status

          # The tax applied to the payout.
          sig { returns(Integer) }
          attr_accessor :tax

          # The timestamp when the payout was last updated, in UTC.
          sig { returns(Time) }
          attr_accessor :updated_at

          # The name of the payout recipient or purpose.
          sig { returns(T.nilable(String)) }
          attr_accessor :name

          # The URL of the document associated with the payout.
          sig { returns(T.nilable(String)) }
          attr_accessor :payout_document_url

          # Any additional remarks or notes associated with the payout.
          sig { returns(T.nilable(String)) }
          attr_accessor :remarks

          sig do
            params(
              amount: Integer,
              business_id: String,
              chargebacks: Integer,
              created_at: Time,
              currency: Dodopayments::Currency::OrSymbol,
              fee: Integer,
              payment_method: String,
              payout_id: String,
              refunds: Integer,
              status:
                Dodopayments::WebhookPayload::Data::Payout::Status::OrSymbol,
              tax: Integer,
              updated_at: Time,
              name: T.nilable(String),
              payout_document_url: T.nilable(String),
              remarks: T.nilable(String),
              payload_type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # The total amount of the payout.
            amount:,
            # The unique identifier of the business associated with the payout.
            business_id:,
            # The total value of chargebacks associated with the payout.
            chargebacks:,
            # The timestamp when the payout was created, in UTC.
            created_at:,
            # The currency of the payout, represented as an ISO 4217 currency code.
            currency:,
            # The fee charged for processing the payout.
            fee:,
            # The payment method used for the payout (e.g., bank transfer, card, etc.).
            payment_method:,
            # The unique identifier of the payout.
            payout_id:,
            # The total value of refunds associated with the payout.
            refunds:,
            # The current status of the payout.
            status:,
            # The tax applied to the payout.
            tax:,
            # The timestamp when the payout was last updated, in UTC.
            updated_at:,
            # The name of the payout recipient or purpose.
            name: nil,
            # The URL of the document associated with the payout.
            payout_document_url: nil,
            # Any additional remarks or notes associated with the payout.
            remarks: nil,
            payload_type: :Payout
          )
          end

          sig do
            override.returns(
              {
                amount: Integer,
                business_id: String,
                chargebacks: Integer,
                created_at: Time,
                currency: Dodopayments::Currency::OrSymbol,
                fee: Integer,
                payload_type: Symbol,
                payment_method: String,
                payout_id: String,
                refunds: Integer,
                status:
                  Dodopayments::WebhookPayload::Data::Payout::Status::OrSymbol,
                tax: Integer,
                updated_at: Time,
                name: T.nilable(String),
                payout_document_url: T.nilable(String),
                remarks: T.nilable(String)
              }
            )
          end
          def to_hash
          end

          # The current status of the payout.
          module Status
            extend Dodopayments::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Dodopayments::WebhookPayload::Data::Payout::Status
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            NOT_INITIATED =
              T.let(
                :not_initiated,
                Dodopayments::WebhookPayload::Data::Payout::Status::TaggedSymbol
              )
            IN_PROGRESS =
              T.let(
                :in_progress,
                Dodopayments::WebhookPayload::Data::Payout::Status::TaggedSymbol
              )
            ON_HOLD =
              T.let(
                :on_hold,
                Dodopayments::WebhookPayload::Data::Payout::Status::TaggedSymbol
              )
            FAILED =
              T.let(
                :failed,
                Dodopayments::WebhookPayload::Data::Payout::Status::TaggedSymbol
              )
            SUCCESS =
              T.let(
                :success,
                Dodopayments::WebhookPayload::Data::Payout::Status::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Dodopayments::WebhookPayload::Data::Payout::Status::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class CreditLedgerEntry < Dodopayments::Models::CreditEntitlements::CreditLedgerEntry
          OrHash =
            T.type_alias do
              T.any(
                Dodopayments::WebhookPayload::Data::CreditLedgerEntry,
                Dodopayments::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :payload_type

          # Response for a ledger entry
          sig { params(payload_type: Symbol).returns(T.attached_class) }
          def self.new(payload_type: :CreditLedgerEntry)
          end

          sig { override.returns({ payload_type: Symbol }) }
          def to_hash
          end
        end

        class CreditBalanceLow < Dodopayments::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Dodopayments::WebhookPayload::Data::CreditBalanceLow,
                Dodopayments::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :available_balance

          # Brand id this credit entitlement belongs to
          sig { returns(String) }
          attr_accessor :brand_id

          sig { returns(String) }
          attr_accessor :credit_entitlement_id

          sig { returns(String) }
          attr_accessor :credit_entitlement_name

          sig { returns(String) }
          attr_accessor :customer_id

          sig { returns(Symbol) }
          attr_accessor :payload_type

          sig { returns(String) }
          attr_accessor :subscription_credits_amount

          sig { returns(String) }
          attr_accessor :subscription_id

          sig { returns(String) }
          attr_accessor :threshold_amount

          sig { returns(Integer) }
          attr_accessor :threshold_percent

          sig do
            params(
              available_balance: String,
              brand_id: String,
              credit_entitlement_id: String,
              credit_entitlement_name: String,
              customer_id: String,
              subscription_credits_amount: String,
              subscription_id: String,
              threshold_amount: String,
              threshold_percent: Integer,
              payload_type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            available_balance:,
            # Brand id this credit entitlement belongs to
            brand_id:,
            credit_entitlement_id:,
            credit_entitlement_name:,
            customer_id:,
            subscription_credits_amount:,
            subscription_id:,
            threshold_amount:,
            threshold_percent:,
            payload_type: :CreditBalanceLow
          )
          end

          sig do
            override.returns(
              {
                available_balance: String,
                brand_id: String,
                credit_entitlement_id: String,
                credit_entitlement_name: String,
                customer_id: String,
                payload_type: Symbol,
                subscription_credits_amount: String,
                subscription_id: String,
                threshold_amount: String,
                threshold_percent: Integer
              }
            )
          end
          def to_hash
          end
        end

        class CreditAutoTopUp < Dodopayments::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Dodopayments::WebhookPayload::Data::CreditAutoTopUp,
                Dodopayments::Internal::AnyHash
              )
            end

          # Brand id of the subscription
          sig { returns(String) }
          attr_accessor :brand_id

          sig { returns(String) }
          attr_accessor :credit_entitlement_id

          sig { returns(String) }
          attr_accessor :credit_entitlement_name

          sig { returns(String) }
          attr_accessor :customer_id

          sig { returns(Symbol) }
          attr_accessor :payload_type

          sig { returns(String) }
          attr_accessor :subscription_id

          # The charged amount in minor units of `currency`.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :amount

          # The credits of the refill. Null when no charge was written.
          sig { returns(T.nilable(String)) }
          attr_accessor :credits

          sig { returns(T.nilable(Dodopayments::Currency::OrSymbol)) }
          attr_accessor :currency

          # The reason of the processor for a failed charge.
          sig { returns(T.nilable(String)) }
          attr_accessor :failure_reason

          sig { returns(T.nilable(String)) }
          attr_accessor :invoice_id

          sig { returns(T.nilable(String)) }
          attr_accessor :payment_id

          sig do
            params(
              brand_id: String,
              credit_entitlement_id: String,
              credit_entitlement_name: String,
              customer_id: String,
              subscription_id: String,
              amount: T.nilable(Integer),
              credits: T.nilable(String),
              currency: T.nilable(Dodopayments::Currency::OrSymbol),
              failure_reason: T.nilable(String),
              invoice_id: T.nilable(String),
              payment_id: T.nilable(String),
              payload_type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Brand id of the subscription
            brand_id:,
            credit_entitlement_id:,
            credit_entitlement_name:,
            customer_id:,
            subscription_id:,
            # The charged amount in minor units of `currency`.
            amount: nil,
            # The credits of the refill. Null when no charge was written.
            credits: nil,
            currency: nil,
            # The reason of the processor for a failed charge.
            failure_reason: nil,
            invoice_id: nil,
            payment_id: nil,
            payload_type: :CreditAutoTopUp
          )
          end

          sig do
            override.returns(
              {
                brand_id: String,
                credit_entitlement_id: String,
                credit_entitlement_name: String,
                customer_id: String,
                payload_type: Symbol,
                subscription_id: String,
                amount: T.nilable(Integer),
                credits: T.nilable(String),
                currency: T.nilable(Dodopayments::Currency::OrSymbol),
                failure_reason: T.nilable(String),
                invoice_id: T.nilable(String),
                payment_id: T.nilable(String)
              }
            )
          end
          def to_hash
          end
        end

        class AbandonedCheckout < Dodopayments::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Dodopayments::WebhookPayload::Data::AbandonedCheckout,
                Dodopayments::Internal::AnyHash
              )
            end

          sig { returns(Time) }
          attr_accessor :abandoned_at

          sig do
            returns(
              Dodopayments::WebhookPayload::Data::AbandonedCheckout::AbandonmentReason::OrSymbol
            )
          end
          attr_accessor :abandonment_reason

          # Brand id this abandoned checkout belongs to
          sig { returns(String) }
          attr_accessor :brand_id

          sig { returns(String) }
          attr_accessor :customer_id

          sig { returns(Symbol) }
          attr_accessor :payload_type

          sig { returns(String) }
          attr_accessor :payment_id

          sig do
            returns(
              Dodopayments::WebhookPayload::Data::AbandonedCheckout::Status::OrSymbol
            )
          end
          attr_accessor :status

          sig { returns(T.nilable(String)) }
          attr_accessor :recovered_payment_id

          sig do
            params(
              abandoned_at: Time,
              abandonment_reason:
                Dodopayments::WebhookPayload::Data::AbandonedCheckout::AbandonmentReason::OrSymbol,
              brand_id: String,
              customer_id: String,
              payment_id: String,
              status:
                Dodopayments::WebhookPayload::Data::AbandonedCheckout::Status::OrSymbol,
              recovered_payment_id: T.nilable(String),
              payload_type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            abandoned_at:,
            abandonment_reason:,
            # Brand id this abandoned checkout belongs to
            brand_id:,
            customer_id:,
            payment_id:,
            status:,
            recovered_payment_id: nil,
            payload_type: :AbandonedCheckout
          )
          end

          sig do
            override.returns(
              {
                abandoned_at: Time,
                abandonment_reason:
                  Dodopayments::WebhookPayload::Data::AbandonedCheckout::AbandonmentReason::OrSymbol,
                brand_id: String,
                customer_id: String,
                payload_type: Symbol,
                payment_id: String,
                status:
                  Dodopayments::WebhookPayload::Data::AbandonedCheckout::Status::OrSymbol,
                recovered_payment_id: T.nilable(String)
              }
            )
          end
          def to_hash
          end

          module AbandonmentReason
            extend Dodopayments::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Dodopayments::WebhookPayload::Data::AbandonedCheckout::AbandonmentReason
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            PAYMENT_FAILED =
              T.let(
                :payment_failed,
                Dodopayments::WebhookPayload::Data::AbandonedCheckout::AbandonmentReason::TaggedSymbol
              )
            CHECKOUT_INCOMPLETE =
              T.let(
                :checkout_incomplete,
                Dodopayments::WebhookPayload::Data::AbandonedCheckout::AbandonmentReason::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Dodopayments::WebhookPayload::Data::AbandonedCheckout::AbandonmentReason::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          module Status
            extend Dodopayments::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Dodopayments::WebhookPayload::Data::AbandonedCheckout::Status
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ABANDONED =
              T.let(
                :abandoned,
                Dodopayments::WebhookPayload::Data::AbandonedCheckout::Status::TaggedSymbol
              )
            RECOVERING =
              T.let(
                :recovering,
                Dodopayments::WebhookPayload::Data::AbandonedCheckout::Status::TaggedSymbol
              )
            RECOVERED =
              T.let(
                :recovered,
                Dodopayments::WebhookPayload::Data::AbandonedCheckout::Status::TaggedSymbol
              )
            EXHAUSTED =
              T.let(
                :exhausted,
                Dodopayments::WebhookPayload::Data::AbandonedCheckout::Status::TaggedSymbol
              )
            OPTED_OUT =
              T.let(
                :opted_out,
                Dodopayments::WebhookPayload::Data::AbandonedCheckout::Status::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Dodopayments::WebhookPayload::Data::AbandonedCheckout::Status::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class DunningAttempt < Dodopayments::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Dodopayments::WebhookPayload::Data::DunningAttempt,
                Dodopayments::Internal::AnyHash
              )
            end

          # Brand id this dunning attempt belongs to
          sig { returns(String) }
          attr_accessor :brand_id

          sig { returns(Time) }
          attr_accessor :created_at

          sig { returns(String) }
          attr_accessor :customer_id

          sig { returns(Symbol) }
          attr_accessor :payload_type

          sig do
            returns(
              Dodopayments::WebhookPayload::Data::DunningAttempt::Status::OrSymbol
            )
          end
          attr_accessor :status

          sig { returns(String) }
          attr_accessor :subscription_id

          sig do
            returns(
              Dodopayments::WebhookPayload::Data::DunningAttempt::TriggerState::OrSymbol
            )
          end
          attr_accessor :trigger_state

          sig { returns(T.nilable(String)) }
          attr_accessor :payment_id

          sig do
            params(
              brand_id: String,
              created_at: Time,
              customer_id: String,
              status:
                Dodopayments::WebhookPayload::Data::DunningAttempt::Status::OrSymbol,
              subscription_id: String,
              trigger_state:
                Dodopayments::WebhookPayload::Data::DunningAttempt::TriggerState::OrSymbol,
              payment_id: T.nilable(String),
              payload_type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Brand id this dunning attempt belongs to
            brand_id:,
            created_at:,
            customer_id:,
            status:,
            subscription_id:,
            trigger_state:,
            payment_id: nil,
            payload_type: :DunningAttempt
          )
          end

          sig do
            override.returns(
              {
                brand_id: String,
                created_at: Time,
                customer_id: String,
                payload_type: Symbol,
                status:
                  Dodopayments::WebhookPayload::Data::DunningAttempt::Status::OrSymbol,
                subscription_id: String,
                trigger_state:
                  Dodopayments::WebhookPayload::Data::DunningAttempt::TriggerState::OrSymbol,
                payment_id: T.nilable(String)
              }
            )
          end
          def to_hash
          end

          module Status
            extend Dodopayments::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Dodopayments::WebhookPayload::Data::DunningAttempt::Status
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            RECOVERING =
              T.let(
                :recovering,
                Dodopayments::WebhookPayload::Data::DunningAttempt::Status::TaggedSymbol
              )
            RECOVERED =
              T.let(
                :recovered,
                Dodopayments::WebhookPayload::Data::DunningAttempt::Status::TaggedSymbol
              )
            EXHAUSTED =
              T.let(
                :exhausted,
                Dodopayments::WebhookPayload::Data::DunningAttempt::Status::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Dodopayments::WebhookPayload::Data::DunningAttempt::Status::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          module TriggerState
            extend Dodopayments::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Dodopayments::WebhookPayload::Data::DunningAttempt::TriggerState
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ON_HOLD =
              T.let(
                :on_hold,
                Dodopayments::WebhookPayload::Data::DunningAttempt::TriggerState::TaggedSymbol
              )
            CANCELLED =
              T.let(
                :cancelled,
                Dodopayments::WebhookPayload::Data::DunningAttempt::TriggerState::TaggedSymbol
              )
            PAST_DUE =
              T.let(
                :past_due,
                Dodopayments::WebhookPayload::Data::DunningAttempt::TriggerState::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Dodopayments::WebhookPayload::Data::DunningAttempt::TriggerState::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class EntitlementGrant < Dodopayments::Models::Entitlements::EntitlementGrant
          OrHash =
            T.type_alias do
              T.any(
                Dodopayments::WebhookPayload::Data::EntitlementGrant,
                Dodopayments::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :payload_type

          # Detailed view of a single entitlement grant: who it's for, its lifecycle state,
          # and any integration-specific delivery payload.
          sig { params(payload_type: Symbol).returns(T.attached_class) }
          def self.new(payload_type: :EntitlementGrant)
          end

          sig { override.returns({ payload_type: Symbol }) }
          def to_hash
          end
        end

        class Invoice < Dodopayments::Models::Invoice
          OrHash =
            T.type_alias do
              T.any(
                Dodopayments::WebhookPayload::Data::Invoice,
                Dodopayments::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :payload_type

          # An invoice-led invoice. Every read and every `invoice.*` webhook uses this
          # schema.
          sig { params(payload_type: Symbol).returns(T.attached_class) }
          def self.new(payload_type: :Invoice)
          end

          sig { override.returns({ payload_type: Symbol }) }
          def to_hash
          end
        end

        class CheckoutSessionBlocked < Dodopayments::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Dodopayments::WebhookPayload::Data::CheckoutSessionBlocked,
                Dodopayments::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :checkout_session_id

          # The reason that the checkout cannot start a live payment.
          sig { returns(String) }
          attr_accessor :message

          sig { returns(Symbol) }
          attr_accessor :payload_type

          # The origin host that the session has when Dodo Payments sends the webhook. When
          # the host of `return_url` is the reason, it is that host, and `message` tells
          # this. Null when the checkout has no host, or has a host of Dodo Payments, a host
          # of a site for links (for example `l.instagram.com`) or a private address. After
          # the refusal, a page load from a different site can set the host, if the session
          # had no host or a host of Dodo Payments.
          sig { returns(T.nilable(String)) }
          attr_accessor :domain

          sig do
            params(
              checkout_session_id: String,
              message: String,
              domain: T.nilable(String),
              payload_type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            checkout_session_id:,
            # The reason that the checkout cannot start a live payment.
            message:,
            # The origin host that the session has when Dodo Payments sends the webhook. When
            # the host of `return_url` is the reason, it is that host, and `message` tells
            # this. Null when the checkout has no host, or has a host of Dodo Payments, a host
            # of a site for links (for example `l.instagram.com`) or a private address. After
            # the refusal, a page load from a different site can set the host, if the session
            # had no host or a host of Dodo Payments.
            domain: nil,
            payload_type: :CheckoutSessionBlocked
          )
          end

          sig do
            override.returns(
              {
                checkout_session_id: String,
                message: String,
                payload_type: Symbol,
                domain: T.nilable(String)
              }
            )
          end
          def to_hash
          end
        end

        class CheckoutSession < Dodopayments::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Dodopayments::WebhookPayload::Data::CheckoutSession,
                Dodopayments::Internal::AnyHash
              )
            end

          sig do
            returns(
              Dodopayments::WebhookPayload::Data::CheckoutSession::BillingAddress
            )
          end
          attr_reader :billing_address

          sig do
            params(
              billing_address:
                Dodopayments::WebhookPayload::Data::CheckoutSession::BillingAddress::OrHash
            ).void
          end
          attr_writer :billing_address

          sig { returns(String) }
          attr_accessor :checkout_session_id

          sig { returns(Time) }
          attr_accessor :created_at

          sig { returns(T::Array[String]) }
          attr_accessor :discount_codes

          sig { returns(Time) }
          attr_accessor :expires_at

          # The source of a checkout session.
          sig do
            returns(
              Dodopayments::WebhookPayload::Data::CheckoutSession::Origin::OrSymbol
            )
          end
          attr_accessor :origin

          sig { returns(Symbol) }
          attr_accessor :payload_type

          sig do
            returns(
              T::Array[
                Dodopayments::WebhookPayload::Data::CheckoutSession::ProductCart
              ]
            )
          end
          attr_accessor :product_cart

          sig do
            returns(
              Dodopayments::WebhookPayload::Data::CheckoutSession::SessionType::OrSymbol
            )
          end
          attr_accessor :session_type

          # The state of a checkout session for a webhook.
          sig do
            returns(
              Dodopayments::WebhookPayload::Data::CheckoutSession::Status::OrSymbol
            )
          end
          attr_accessor :status

          sig { returns(Time) }
          attr_accessor :updated_at

          sig { returns(T.nilable(Dodopayments::Currency::OrSymbol)) }
          attr_accessor :billing_currency

          # The email that the buyer entered, else the email that the merchant set.
          sig { returns(T.nilable(String)) }
          attr_accessor :customer_email

          sig { returns(T.nilable(String)) }
          attr_accessor :customer_id

          # The name that the buyer entered, else the name that the merchant set.
          sig { returns(T.nilable(String)) }
          attr_accessor :customer_name

          sig { returns(T.nilable(T.anything)) }
          attr_reader :metadata

          sig { params(metadata: T.anything).void }
          attr_writer :metadata

          # The payment that decides the outcome of the session: a succeeded payment, else
          # the newest attempt.
          sig { returns(T.nilable(String)) }
          attr_accessor :payment_id

          sig { returns(T.nilable(Dodopayments::IntentStatus::OrSymbol)) }
          attr_accessor :payment_status

          sig do
            params(
              billing_address:
                Dodopayments::WebhookPayload::Data::CheckoutSession::BillingAddress::OrHash,
              checkout_session_id: String,
              created_at: Time,
              discount_codes: T::Array[String],
              expires_at: Time,
              origin:
                Dodopayments::WebhookPayload::Data::CheckoutSession::Origin::OrSymbol,
              product_cart:
                T::Array[
                  Dodopayments::WebhookPayload::Data::CheckoutSession::ProductCart::OrHash
                ],
              session_type:
                Dodopayments::WebhookPayload::Data::CheckoutSession::SessionType::OrSymbol,
              status:
                Dodopayments::WebhookPayload::Data::CheckoutSession::Status::OrSymbol,
              updated_at: Time,
              billing_currency: T.nilable(Dodopayments::Currency::OrSymbol),
              customer_email: T.nilable(String),
              customer_id: T.nilable(String),
              customer_name: T.nilable(String),
              metadata: T.anything,
              payment_id: T.nilable(String),
              payment_status: T.nilable(Dodopayments::IntentStatus::OrSymbol),
              payload_type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            billing_address:,
            checkout_session_id:,
            created_at:,
            discount_codes:,
            expires_at:,
            # The source of a checkout session.
            origin:,
            product_cart:,
            session_type:,
            # The state of a checkout session for a webhook.
            status:,
            updated_at:,
            billing_currency: nil,
            # The email that the buyer entered, else the email that the merchant set.
            customer_email: nil,
            customer_id: nil,
            # The name that the buyer entered, else the name that the merchant set.
            customer_name: nil,
            metadata: nil,
            # The payment that decides the outcome of the session: a succeeded payment, else
            # the newest attempt.
            payment_id: nil,
            payment_status: nil,
            payload_type: :CheckoutSession
          )
          end

          sig do
            override.returns(
              {
                billing_address:
                  Dodopayments::WebhookPayload::Data::CheckoutSession::BillingAddress,
                checkout_session_id: String,
                created_at: Time,
                discount_codes: T::Array[String],
                expires_at: Time,
                origin:
                  Dodopayments::WebhookPayload::Data::CheckoutSession::Origin::OrSymbol,
                payload_type: Symbol,
                product_cart:
                  T::Array[
                    Dodopayments::WebhookPayload::Data::CheckoutSession::ProductCart
                  ],
                session_type:
                  Dodopayments::WebhookPayload::Data::CheckoutSession::SessionType::OrSymbol,
                status:
                  Dodopayments::WebhookPayload::Data::CheckoutSession::Status::OrSymbol,
                updated_at: Time,
                billing_currency: T.nilable(Dodopayments::Currency::OrSymbol),
                customer_email: T.nilable(String),
                customer_id: T.nilable(String),
                customer_name: T.nilable(String),
                metadata: T.anything,
                payment_id: T.nilable(String),
                payment_status: T.nilable(Dodopayments::IntentStatus::OrSymbol)
              }
            )
          end
          def to_hash
          end

          class BillingAddress < Dodopayments::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Dodopayments::WebhookPayload::Data::CheckoutSession::BillingAddress,
                  Dodopayments::Internal::AnyHash
                )
              end

            sig { returns(T.nilable(String)) }
            attr_accessor :city

            # ISO country code alpha2 variant
            sig { returns(T.nilable(Dodopayments::CountryCode::OrSymbol)) }
            attr_accessor :country

            sig { returns(T.nilable(String)) }
            attr_accessor :state

            sig { returns(T.nilable(String)) }
            attr_accessor :street

            sig { returns(T.nilable(String)) }
            attr_accessor :zipcode

            sig do
              params(
                city: T.nilable(String),
                country: T.nilable(Dodopayments::CountryCode::OrSymbol),
                state: T.nilable(String),
                street: T.nilable(String),
                zipcode: T.nilable(String)
              ).returns(T.attached_class)
            end
            def self.new(
              city: nil,
              # ISO country code alpha2 variant
              country: nil,
              state: nil,
              street: nil,
              zipcode: nil
            )
            end

            sig do
              override.returns(
                {
                  city: T.nilable(String),
                  country: T.nilable(Dodopayments::CountryCode::OrSymbol),
                  state: T.nilable(String),
                  street: T.nilable(String),
                  zipcode: T.nilable(String)
                }
              )
            end
            def to_hash
            end
          end

          # The source of a checkout session.
          module Origin
            extend Dodopayments::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Dodopayments::WebhookPayload::Data::CheckoutSession::Origin
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            MERCHANT =
              T.let(
                :merchant,
                Dodopayments::WebhookPayload::Data::CheckoutSession::Origin::TaggedSymbol
              )
            RECOVERY =
              T.let(
                :recovery,
                Dodopayments::WebhookPayload::Data::CheckoutSession::Origin::TaggedSymbol
              )
            DUNNING =
              T.let(
                :dunning,
                Dodopayments::WebhookPayload::Data::CheckoutSession::Origin::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Dodopayments::WebhookPayload::Data::CheckoutSession::Origin::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class ProductCart < Dodopayments::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Dodopayments::WebhookPayload::Data::CheckoutSession::ProductCart,
                  Dodopayments::Internal::AnyHash
                )
              end

            sig { returns(String) }
            attr_accessor :product_id

            sig { returns(Integer) }
            attr_accessor :quantity

            # The amount that the merchant set for a pay-what-you-want product.
            sig { returns(T.nilable(Integer)) }
            attr_accessor :amount

            # One product line of a checkout session.
            sig do
              params(
                product_id: String,
                quantity: Integer,
                amount: T.nilable(Integer)
              ).returns(T.attached_class)
            end
            def self.new(
              product_id:,
              quantity:,
              # The amount that the merchant set for a pay-what-you-want product.
              amount: nil
            )
            end

            sig do
              override.returns(
                {
                  product_id: String,
                  quantity: Integer,
                  amount: T.nilable(Integer)
                }
              )
            end
            def to_hash
            end
          end

          module SessionType
            extend Dodopayments::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Dodopayments::WebhookPayload::Data::CheckoutSession::SessionType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ONE_TIME =
              T.let(
                :one_time,
                Dodopayments::WebhookPayload::Data::CheckoutSession::SessionType::TaggedSymbol
              )
            SUBSCRIPTION =
              T.let(
                :subscription,
                Dodopayments::WebhookPayload::Data::CheckoutSession::SessionType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Dodopayments::WebhookPayload::Data::CheckoutSession::SessionType::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # The state of a checkout session for a webhook.
          module Status
            extend Dodopayments::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Dodopayments::WebhookPayload::Data::CheckoutSession::Status
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            OPEN =
              T.let(
                :open,
                Dodopayments::WebhookPayload::Data::CheckoutSession::Status::TaggedSymbol
              )
            PAID =
              T.let(
                :paid,
                Dodopayments::WebhookPayload::Data::CheckoutSession::Status::TaggedSymbol
              )
            EXPIRED =
              T.let(
                :expired,
                Dodopayments::WebhookPayload::Data::CheckoutSession::Status::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Dodopayments::WebhookPayload::Data::CheckoutSession::Status::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class Customer < Dodopayments::Models::Customer
          OrHash =
            T.type_alias do
              T.any(
                Dodopayments::WebhookPayload::Data::Customer,
                Dodopayments::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :payload_type

          sig { params(payload_type: Symbol).returns(T.attached_class) }
          def self.new(payload_type: :Customer)
          end

          sig { override.returns({ payload_type: Symbol }) }
          def to_hash
          end
        end

        class Product < Dodopayments::Models::Product
          OrHash =
            T.type_alias do
              T.any(
                Dodopayments::WebhookPayload::Data::Product,
                Dodopayments::Internal::AnyHash
              )
            end

          # `true` when the merchant archived the product.
          sig { returns(T::Boolean) }
          attr_accessor :is_archived

          sig { returns(Symbol) }
          attr_accessor :payload_type

          sig do
            params(is_archived: T::Boolean, payload_type: Symbol).returns(
              T.attached_class
            )
          end
          def self.new(
            # `true` when the merchant archived the product.
            is_archived:,
            payload_type: :Product
          )
          end

          sig do
            override.returns({ is_archived: T::Boolean, payload_type: Symbol })
          end
          def to_hash
          end
        end

        class Discount < Dodopayments::Models::Discount
          OrHash =
            T.type_alias do
              T.any(
                Dodopayments::WebhookPayload::Data::Discount,
                Dodopayments::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :payload_type

          # The time when the merchant deleted the discount. Null for a live discount.
          sig { returns(T.nilable(Time)) }
          attr_accessor :deleted_at

          sig do
            params(deleted_at: T.nilable(Time), payload_type: Symbol).returns(
              T.attached_class
            )
          end
          def self.new(
            # The time when the merchant deleted the discount. Null for a live discount.
            deleted_at: nil,
            payload_type: :Discount
          )
          end

          sig do
            override.returns(
              { payload_type: Symbol, deleted_at: T.nilable(Time) }
            )
          end
          def to_hash
          end
        end

        sig do
          override.returns(
            T::Array[Dodopayments::WebhookPayload::Data::Variants]
          )
        end
        def self.variants
        end
      end
    end
  end
end

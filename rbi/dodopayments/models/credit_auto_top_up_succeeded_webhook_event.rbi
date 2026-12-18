# typed: strong

module Dodopayments
  module Models
    class CreditAutoTopUpSucceededWebhookEvent < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::CreditAutoTopUpSucceededWebhookEvent,
            Dodopayments::Internal::AnyHash
          )
        end

      # The business identifier
      sig { returns(String) }
      attr_accessor :business_id

      # Webhook payload for credit.auto_top_up.succeeded and credit.auto_top_up.failed
      # events
      sig { returns(Dodopayments::CreditAutoTopUpSucceededWebhookEvent::Data) }
      attr_reader :data

      sig do
        params(
          data: Dodopayments::CreditAutoTopUpSucceededWebhookEvent::Data::OrHash
        ).void
      end
      attr_writer :data

      # The timestamp of when the event occurred
      sig { returns(Time) }
      attr_accessor :timestamp

      # The event type
      sig { returns(Symbol) }
      attr_accessor :type

      sig do
        params(
          business_id: String,
          data:
            Dodopayments::CreditAutoTopUpSucceededWebhookEvent::Data::OrHash,
          timestamp: Time,
          type: Symbol
        ).returns(T.attached_class)
      end
      def self.new(
        # The business identifier
        business_id:,
        # Webhook payload for credit.auto_top_up.succeeded and credit.auto_top_up.failed
        # events
        data:,
        # The timestamp of when the event occurred
        timestamp:,
        # The event type
        type: :"credit.auto_top_up.succeeded"
      )
      end

      sig do
        override.returns(
          {
            business_id: String,
            data: Dodopayments::CreditAutoTopUpSucceededWebhookEvent::Data,
            timestamp: Time,
            type: Symbol
          }
        )
      end
      def to_hash
      end

      class Data < Dodopayments::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::CreditAutoTopUpSucceededWebhookEvent::Data,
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

        sig { returns(String) }
        attr_accessor :subscription_id

        # The charged amount in minor units of `currency`.
        sig { returns(T.nilable(Integer)) }
        attr_accessor :amount

        # The credits of the refill. Null when no charge was written.
        sig { returns(T.nilable(String)) }
        attr_accessor :credits

        sig { returns(T.nilable(Dodopayments::Currency::TaggedSymbol)) }
        attr_accessor :currency

        # The reason of the processor for a failed charge.
        sig { returns(T.nilable(String)) }
        attr_accessor :failure_reason

        sig { returns(T.nilable(String)) }
        attr_accessor :invoice_id

        sig { returns(T.nilable(String)) }
        attr_accessor :payment_id

        # Webhook payload for credit.auto_top_up.succeeded and credit.auto_top_up.failed
        # events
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
            payment_id: T.nilable(String)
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
          payment_id: nil
        )
        end

        sig do
          override.returns(
            {
              brand_id: String,
              credit_entitlement_id: String,
              credit_entitlement_name: String,
              customer_id: String,
              subscription_id: String,
              amount: T.nilable(Integer),
              credits: T.nilable(String),
              currency: T.nilable(Dodopayments::Currency::TaggedSymbol),
              failure_reason: T.nilable(String),
              invoice_id: T.nilable(String),
              payment_id: T.nilable(String)
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end

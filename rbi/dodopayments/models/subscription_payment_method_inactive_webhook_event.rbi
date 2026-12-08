# typed: strong

module Dodopayments
  module Models
    class SubscriptionPaymentMethodInactiveWebhookEvent < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::SubscriptionPaymentMethodInactiveWebhookEvent,
            Dodopayments::Internal::AnyHash
          )
        end

      # The business identifier
      sig { returns(String) }
      attr_accessor :business_id

      # Subscription payload sent on a webhook. It carries every field of
      # `SubscriptionResponse`, plus the grace-period deadline.
      sig do
        returns(
          Dodopayments::SubscriptionPaymentMethodInactiveWebhookEvent::Data
        )
      end
      attr_reader :data

      sig do
        params(
          data:
            Dodopayments::SubscriptionPaymentMethodInactiveWebhookEvent::Data::OrHash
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
            Dodopayments::SubscriptionPaymentMethodInactiveWebhookEvent::Data::OrHash,
          timestamp: Time,
          type: Symbol
        ).returns(T.attached_class)
      end
      def self.new(
        # The business identifier
        business_id:,
        # Subscription payload sent on a webhook. It carries every field of
        # `SubscriptionResponse`, plus the grace-period deadline.
        data:,
        # The timestamp of when the event occurred
        timestamp:,
        # The event type
        type: :"subscription.payment_method_inactive"
      )
      end

      sig do
        override.returns(
          {
            business_id: String,
            data:
              Dodopayments::SubscriptionPaymentMethodInactiveWebhookEvent::Data,
            timestamp: Time,
            type: Symbol
          }
        )
      end
      def to_hash
      end

      class Data < Dodopayments::Models::Subscription
        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::SubscriptionPaymentMethodInactiveWebhookEvent::Data,
              Dodopayments::Internal::AnyHash
            )
          end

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

        # Subscription payload sent on a webhook. It carries every field of
        # `SubscriptionResponse`, plus the grace-period deadline.
        sig do
          params(
            past_due_ends_at: T.nilable(Time),
            payment_id: T.nilable(String)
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
          payment_id: nil
        )
        end

        sig do
          override.returns(
            { past_due_ends_at: T.nilable(Time), payment_id: T.nilable(String) }
          )
        end
        def to_hash
        end
      end
    end
  end
end

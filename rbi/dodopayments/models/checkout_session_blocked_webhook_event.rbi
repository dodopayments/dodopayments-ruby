# typed: strong

module Dodopayments
  module Models
    class CheckoutSessionBlockedWebhookEvent < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::CheckoutSessionBlockedWebhookEvent,
            Dodopayments::Internal::AnyHash
          )
        end

      # The business identifier
      sig { returns(String) }
      attr_accessor :business_id

      # The payload of a `checkout_session.blocked` webhook.
      sig { returns(Dodopayments::CheckoutSessionBlockedWebhookEvent::Data) }
      attr_reader :data

      sig do
        params(
          data: Dodopayments::CheckoutSessionBlockedWebhookEvent::Data::OrHash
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
          data: Dodopayments::CheckoutSessionBlockedWebhookEvent::Data::OrHash,
          timestamp: Time,
          type: Symbol
        ).returns(T.attached_class)
      end
      def self.new(
        # The business identifier
        business_id:,
        # The payload of a `checkout_session.blocked` webhook.
        data:,
        # The timestamp of when the event occurred
        timestamp:,
        # The event type
        type: :"checkout_session.blocked"
      )
      end

      sig do
        override.returns(
          {
            business_id: String,
            data: Dodopayments::CheckoutSessionBlockedWebhookEvent::Data,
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
              Dodopayments::CheckoutSessionBlockedWebhookEvent::Data,
              Dodopayments::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :checkout_session_id

        # The reason that the checkout cannot start a live payment.
        sig { returns(String) }
        attr_accessor :message

        # The origin host that the session has when Dodo Payments sends the webhook. When
        # the host of `return_url` is the reason, it is that host, and `message` tells
        # this. Null when the checkout has no host, or has a host of Dodo Payments, a host
        # of a site for links (for example `l.instagram.com`) or a private address. After
        # the refusal, a page load from a different site can set the host, if the session
        # had no host or a host of Dodo Payments.
        sig { returns(T.nilable(String)) }
        attr_accessor :domain

        # The payload of a `checkout_session.blocked` webhook.
        sig do
          params(
            checkout_session_id: String,
            message: String,
            domain: T.nilable(String)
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
          domain: nil
        )
        end

        sig do
          override.returns(
            {
              checkout_session_id: String,
              message: String,
              domain: T.nilable(String)
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end

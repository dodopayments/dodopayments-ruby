# frozen_string_literal: true

module Dodopayments
  module Models
    class CheckoutSessionBlockedWebhookEvent < Dodopayments::Internal::Type::BaseModel
      # @!attribute business_id
      #   The business identifier
      #
      #   @return [String]
      required :business_id, String

      # @!attribute data
      #   The payload of a `checkout_session.blocked` webhook.
      #
      #   @return [Dodopayments::Models::CheckoutSessionBlockedWebhookEvent::Data]
      required :data, -> { Dodopayments::CheckoutSessionBlockedWebhookEvent::Data }

      # @!attribute timestamp
      #   The timestamp of when the event occurred
      #
      #   @return [Time]
      required :timestamp, Time

      # @!attribute type
      #   The event type
      #
      #   @return [Symbol, :"checkout_session.blocked"]
      required :type, const: :"checkout_session.blocked"

      # @!method initialize(business_id:, data:, timestamp:, type: :"checkout_session.blocked")
      #   @param business_id [String] The business identifier
      #
      #   @param data [Dodopayments::Models::CheckoutSessionBlockedWebhookEvent::Data] The payload of a `checkout_session.blocked` webhook.
      #
      #   @param timestamp [Time] The timestamp of when the event occurred
      #
      #   @param type [Symbol, :"checkout_session.blocked"] The event type

      # @see Dodopayments::Models::CheckoutSessionBlockedWebhookEvent#data
      class Data < Dodopayments::Internal::Type::BaseModel
        # @!attribute checkout_session_id
        #
        #   @return [String]
        required :checkout_session_id, String

        # @!attribute message
        #   The reason that the checkout cannot start a live payment.
        #
        #   @return [String]
        required :message, String

        # @!attribute domain
        #   The origin host that the session has when Dodo Payments sends the webhook. When
        #   the host of `return_url` is the reason, it is that host, and `message` tells
        #   this. Null when the checkout has no host, or has a host of Dodo Payments, a host
        #   of a site for links (for example `l.instagram.com`) or a private address. After
        #   the refusal, a page load from a different site can set the host, if the session
        #   had no host or a host of Dodo Payments.
        #
        #   @return [String, nil]
        optional :domain, String, nil?: true

        # @!method initialize(checkout_session_id:, message:, domain: nil)
        #   Some parameter documentations has been truncated, see
        #   {Dodopayments::Models::CheckoutSessionBlockedWebhookEvent::Data} for more
        #   details.
        #
        #   The payload of a `checkout_session.blocked` webhook.
        #
        #   @param checkout_session_id [String]
        #
        #   @param message [String] The reason that the checkout cannot start a live payment.
        #
        #   @param domain [String, nil] The origin host that the session has when Dodo Payments sends the webhook. When
      end
    end
  end
end

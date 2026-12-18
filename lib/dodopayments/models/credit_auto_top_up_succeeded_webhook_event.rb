# frozen_string_literal: true

module Dodopayments
  module Models
    class CreditAutoTopUpSucceededWebhookEvent < Dodopayments::Internal::Type::BaseModel
      # @!attribute business_id
      #   The business identifier
      #
      #   @return [String]
      required :business_id, String

      # @!attribute data
      #   Webhook payload for credit.auto_top_up.succeeded and credit.auto_top_up.failed
      #   events
      #
      #   @return [Dodopayments::Models::CreditAutoTopUpSucceededWebhookEvent::Data]
      required :data, -> { Dodopayments::CreditAutoTopUpSucceededWebhookEvent::Data }

      # @!attribute timestamp
      #   The timestamp of when the event occurred
      #
      #   @return [Time]
      required :timestamp, Time

      # @!attribute type
      #   The event type
      #
      #   @return [Symbol, :"credit.auto_top_up.succeeded"]
      required :type, const: :"credit.auto_top_up.succeeded"

      # @!method initialize(business_id:, data:, timestamp:, type: :"credit.auto_top_up.succeeded")
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::CreditAutoTopUpSucceededWebhookEvent} for more details.
      #
      #   @param business_id [String] The business identifier
      #
      #   @param data [Dodopayments::Models::CreditAutoTopUpSucceededWebhookEvent::Data] Webhook payload for credit.auto_top_up.succeeded and credit.auto_top_up.failed e
      #
      #   @param timestamp [Time] The timestamp of when the event occurred
      #
      #   @param type [Symbol, :"credit.auto_top_up.succeeded"] The event type

      # @see Dodopayments::Models::CreditAutoTopUpSucceededWebhookEvent#data
      class Data < Dodopayments::Internal::Type::BaseModel
        # @!attribute brand_id
        #   Brand id of the subscription
        #
        #   @return [String]
        required :brand_id, String

        # @!attribute credit_entitlement_id
        #
        #   @return [String]
        required :credit_entitlement_id, String

        # @!attribute credit_entitlement_name
        #
        #   @return [String]
        required :credit_entitlement_name, String

        # @!attribute customer_id
        #
        #   @return [String]
        required :customer_id, String

        # @!attribute subscription_id
        #
        #   @return [String]
        required :subscription_id, String

        # @!attribute amount
        #   The charged amount in minor units of `currency`.
        #
        #   @return [Integer, nil]
        optional :amount, Integer, nil?: true

        # @!attribute credits
        #   The credits of the refill. Null when no charge was written.
        #
        #   @return [String, nil]
        optional :credits, String, nil?: true

        # @!attribute currency
        #
        #   @return [Symbol, Dodopayments::Models::Currency, nil]
        optional :currency, enum: -> { Dodopayments::Currency }, nil?: true

        # @!attribute failure_reason
        #   The reason of the processor for a failed charge.
        #
        #   @return [String, nil]
        optional :failure_reason, String, nil?: true

        # @!attribute invoice_id
        #
        #   @return [String, nil]
        optional :invoice_id, String, nil?: true

        # @!attribute payment_id
        #
        #   @return [String, nil]
        optional :payment_id, String, nil?: true

        # @!method initialize(brand_id:, credit_entitlement_id:, credit_entitlement_name:, customer_id:, subscription_id:, amount: nil, credits: nil, currency: nil, failure_reason: nil, invoice_id: nil, payment_id: nil)
        #   Webhook payload for credit.auto_top_up.succeeded and credit.auto_top_up.failed
        #   events
        #
        #   @param brand_id [String] Brand id of the subscription
        #
        #   @param credit_entitlement_id [String]
        #
        #   @param credit_entitlement_name [String]
        #
        #   @param customer_id [String]
        #
        #   @param subscription_id [String]
        #
        #   @param amount [Integer, nil] The charged amount in minor units of `currency`.
        #
        #   @param credits [String, nil] The credits of the refill. Null when no charge was written.
        #
        #   @param currency [Symbol, Dodopayments::Models::Currency, nil]
        #
        #   @param failure_reason [String, nil] The reason of the processor for a failed charge.
        #
        #   @param invoice_id [String, nil]
        #
        #   @param payment_id [String, nil]
      end
    end
  end
end

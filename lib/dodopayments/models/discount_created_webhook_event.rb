# frozen_string_literal: true

module Dodopayments
  module Models
    class DiscountCreatedWebhookEvent < Dodopayments::Internal::Type::BaseModel
      # @!attribute business_id
      #   The business identifier
      #
      #   @return [String]
      required :business_id, String

      # @!attribute data
      #   A discount, with `deleted_at`. A deleted discount still loads.
      #
      #   @return [Dodopayments::Models::DiscountCreatedWebhookEvent::Data]
      required :data, -> { Dodopayments::DiscountCreatedWebhookEvent::Data }

      # @!attribute timestamp
      #   The timestamp of when the event occurred
      #
      #   @return [Time]
      required :timestamp, Time

      # @!attribute type
      #   The event type
      #
      #   @return [Symbol, :"discount.created"]
      required :type, const: :"discount.created"

      # @!method initialize(business_id:, data:, timestamp:, type: :"discount.created")
      #   @param business_id [String] The business identifier
      #
      #   @param data [Dodopayments::Models::DiscountCreatedWebhookEvent::Data] A discount, with `deleted_at`. A deleted discount still loads.
      #
      #   @param timestamp [Time] The timestamp of when the event occurred
      #
      #   @param type [Symbol, :"discount.created"] The event type

      # @see Dodopayments::Models::DiscountCreatedWebhookEvent#data
      class Data < Dodopayments::Models::Discount
        # @!attribute deleted_at
        #   The time when the merchant deleted the discount. Null for a live discount.
        #
        #   @return [Time, nil]
        optional :deleted_at, Time, nil?: true

        # @!method initialize(deleted_at: nil)
        #   A discount, with `deleted_at`. A deleted discount still loads.
        #
        #   @param deleted_at [Time, nil] The time when the merchant deleted the discount. Null for a live discount.
      end
    end
  end
end

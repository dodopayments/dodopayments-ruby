# frozen_string_literal: true

module Dodopayments
  module Models
    class DiscountUpdatedWebhookEvent < Dodopayments::Internal::Type::BaseModel
      # @!attribute business_id
      #   The business identifier
      #
      #   @return [String]
      required :business_id, String

      # @!attribute data
      #   A discount, with `deleted_at`. A deleted discount still loads.
      #
      #   @return [Dodopayments::Models::DiscountUpdatedWebhookEvent::Data]
      required :data, -> { Dodopayments::DiscountUpdatedWebhookEvent::Data }

      # @!attribute timestamp
      #   The timestamp of when the event occurred
      #
      #   @return [Time]
      required :timestamp, Time

      # @!attribute type
      #   The event type
      #
      #   @return [Symbol, :"discount.updated"]
      required :type, const: :"discount.updated"

      # @!method initialize(business_id:, data:, timestamp:, type: :"discount.updated")
      #   @param business_id [String] The business identifier
      #
      #   @param data [Dodopayments::Models::DiscountUpdatedWebhookEvent::Data] A discount, with `deleted_at`. A deleted discount still loads.
      #
      #   @param timestamp [Time] The timestamp of when the event occurred
      #
      #   @param type [Symbol, :"discount.updated"] The event type

      # @see Dodopayments::Models::DiscountUpdatedWebhookEvent#data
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

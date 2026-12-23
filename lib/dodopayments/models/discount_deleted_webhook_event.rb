# frozen_string_literal: true

module Dodopayments
  module Models
    class DiscountDeletedWebhookEvent < Dodopayments::Internal::Type::BaseModel
      # @!attribute business_id
      #   The business identifier
      #
      #   @return [String]
      required :business_id, String

      # @!attribute data
      #   A discount, with `deleted_at`. A deleted discount still loads.
      #
      #   @return [Dodopayments::Models::DiscountDeletedWebhookEvent::Data]
      required :data, -> { Dodopayments::DiscountDeletedWebhookEvent::Data }

      # @!attribute timestamp
      #   The timestamp of when the event occurred
      #
      #   @return [Time]
      required :timestamp, Time

      # @!attribute type
      #   The event type
      #
      #   @return [Symbol, :"discount.deleted"]
      required :type, const: :"discount.deleted"

      # @!method initialize(business_id:, data:, timestamp:, type: :"discount.deleted")
      #   @param business_id [String] The business identifier
      #
      #   @param data [Dodopayments::Models::DiscountDeletedWebhookEvent::Data] A discount, with `deleted_at`. A deleted discount still loads.
      #
      #   @param timestamp [Time] The timestamp of when the event occurred
      #
      #   @param type [Symbol, :"discount.deleted"] The event type

      # @see Dodopayments::Models::DiscountDeletedWebhookEvent#data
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

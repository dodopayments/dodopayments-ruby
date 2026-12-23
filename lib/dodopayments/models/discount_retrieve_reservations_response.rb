# frozen_string_literal: true

module Dodopayments
  module Models
    # @see Dodopayments::Resources::Discounts#retrieve_reservations
    class DiscountRetrieveReservationsResponse < Dodopayments::Internal::Type::BaseModel
      # @!attribute items
      #   Unpaid payments that hold one use of the code each.
      #
      #   @return [Array<Dodopayments::Models::DiscountRetrieveReservationsResponse::Item>]
      required :items,
               -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::Models::DiscountRetrieveReservationsResponse::Item] }

      # @!method initialize(items:)
      #   The open holds of a discount code, newest first, a maximum of 100.
      #
      #   @param items [Array<Dodopayments::Models::DiscountRetrieveReservationsResponse::Item>] Unpaid payments that hold one use of the code each.

      class Item < Dodopayments::Internal::Type::BaseModel
        # @!attribute created_at
        #
        #   @return [Time]
        required :created_at, Time

        # @!attribute customer_id
        #
        #   @return [String]
        required :customer_id, String

        # @!attribute expires_at
        #   The hold ends at this time if the payment is still open.
        #
        #   @return [Time]
        required :expires_at, Time

        # @!attribute payment_id
        #   The payment that holds the use. Cancel it to free the use.
        #
        #   @return [String]
        required :payment_id, String

        # @!attribute payment_status
        #   The status of the payment. `null` before the provider call.
        #
        #   @return [Symbol, Dodopayments::Models::IntentStatus, nil]
        optional :payment_status, enum: -> { Dodopayments::IntentStatus }, nil?: true

        # @!attribute subscription_id
        #   The subscription that has this payment as its first payment. Cancel the
        #   subscription to free the use.
        #
        #   @return [String, nil]
        optional :subscription_id, String, nil?: true

        # @!method initialize(created_at:, customer_id:, expires_at:, payment_id:, payment_status: nil, subscription_id: nil)
        #   Some parameter documentations has been truncated, see
        #   {Dodopayments::Models::DiscountRetrieveReservationsResponse::Item} for more
        #   details.
        #
        #   One open reservation and the first subscription of its payment, if any.
        #
        #   @param created_at [Time]
        #
        #   @param customer_id [String]
        #
        #   @param expires_at [Time] The hold ends at this time if the payment is still open.
        #
        #   @param payment_id [String] The payment that holds the use. Cancel it to free the use.
        #
        #   @param payment_status [Symbol, Dodopayments::Models::IntentStatus, nil] The status of the payment. `null` before the provider call.
        #
        #   @param subscription_id [String, nil] The subscription that has this payment as its first payment. Cancel the subscrip
      end
    end
  end
end

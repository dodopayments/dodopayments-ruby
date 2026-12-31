# frozen_string_literal: true

module Dodopayments
  module Models
    class UpsellReportRevenue < Dodopayments::Internal::Type::BaseModel
      # @!attribute amount
      #   In the smallest unit of the currency.
      #
      #   @return [Integer]
      required :amount, Integer

      # @!attribute currency
      #
      #   @return [String]
      required :currency, String

      # @!attribute payments
      #
      #   @return [Integer]
      required :payments, Integer

      # @!method initialize(amount:, currency:, payments:)
      #   The succeeded payments of an offer in one currency. A refund does not decrease
      #   the amount.
      #
      #   @param amount [Integer] In the smallest unit of the currency.
      #
      #   @param currency [String]
      #
      #   @param payments [Integer]
    end
  end
end

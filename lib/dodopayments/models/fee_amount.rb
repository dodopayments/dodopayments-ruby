# frozen_string_literal: true

module Dodopayments
  module Models
    class FeeAmount < Dodopayments::Internal::Type::BaseModel
      # @!attribute amount
      #   The fee in the smallest unit of `currency`, for example cents for USD.
      #
      #   @return [Integer]
      required :amount, Integer

      # @!attribute currency
      #   The currency of the fee.
      #
      #   @return [Symbol, Dodopayments::Models::Currency]
      required :currency, enum: -> { Dodopayments::Currency }

      # @!method initialize(amount:, currency:)
      #   A fee that Dodo takes, net of its reversals.
      #
      #   @param amount [Integer] The fee in the smallest unit of `currency`, for example cents for USD.
      #
      #   @param currency [Symbol, Dodopayments::Models::Currency] The currency of the fee.
    end
  end
end

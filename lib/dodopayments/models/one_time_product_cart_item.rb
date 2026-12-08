# frozen_string_literal: true

module Dodopayments
  module Models
    class OneTimeProductCartItem < Dodopayments::Internal::Type::BaseModel
      # @!attribute product_id
      #
      #   @return [String]
      required :product_id, String

      # @!attribute quantity
      #
      #   @return [Integer]
      required :quantity, Integer

      # @!attribute addons
      #   The add-ons of this product line. The payment charges each add-on one time.
      #
      #   @return [Array<Dodopayments::Models::AttachAddon>, nil]
      optional :addons, -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::AttachAddon] }, nil?: true

      # @!attribute amount
      #   Amount the customer pays if pay_what_you_want is enabled. If disabled then
      #   amount will be ignored Represented in the lowest denomination of the currency
      #   (e.g., cents for USD). For example, to charge $1.00, pass `100`.
      #
      #   @return [Integer, nil]
      optional :amount, Integer, nil?: true

      # @!method initialize(product_id:, quantity:, addons: nil, amount: nil)
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::OneTimeProductCartItem} for more details.
      #
      #   @param product_id [String]
      #
      #   @param quantity [Integer]
      #
      #   @param addons [Array<Dodopayments::Models::AttachAddon>, nil] The add-ons of this product line. The payment charges each add-on one time.
      #
      #   @param amount [Integer, nil] Amount the customer pays if pay_what_you_want is enabled. If disabled then amoun
    end
  end
end

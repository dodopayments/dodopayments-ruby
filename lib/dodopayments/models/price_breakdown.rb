# frozen_string_literal: true

module Dodopayments
  module Models
    class PriceBreakdown < Dodopayments::Internal::Type::BaseModel
      # @!attribute currency
      #   The currency of the tier prices and amounts: the add-on currency.
      #
      #   @return [Symbol, Dodopayments::Models::Currency]
      required :currency, enum: -> { Dodopayments::Currency }

      # @!attribute model
      #   The pricing model of the line. It is `volume` or `graduated`.
      #
      #   @return [Symbol, Dodopayments::Models::AddonPricingModel]
      required :model, enum: -> { Dodopayments::AddonPricingModel }

      # @!attribute tiers
      #   All the tiers of the add-on when the price was calculated, in the order of
      #   `min`.
      #
      #   @return [Array<Dodopayments::Models::PriceBreakdown::Tier>]
      required :tiers, -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::PriceBreakdown::Tier] }

      # @!method initialize(currency:, model:, tiers:)
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::PriceBreakdown} for more details.
      #
      #   The tiers that set the price of a Volume or Graduated line, with the quantity
      #   and the amount of each tier.
      #
      #   @param currency [Symbol, Dodopayments::Models::Currency] The currency of the tier prices and amounts: the add-on currency.
      #
      #   @param model [Symbol, Dodopayments::Models::AddonPricingModel] The pricing model of the line. It is `volume` or `graduated`.
      #
      #   @param tiers [Array<Dodopayments::Models::PriceBreakdown::Tier>] All the tiers of the add-on when the price was calculated, in the order of `min`

      class Tier < Dodopayments::Internal::Type::BaseModel
        # @!attribute amount
        #   `quantity` × `unit_price`, before discounts.
        #
        #   @return [Integer]
        required :amount, Integer

        # @!attribute min
        #
        #   @return [Integer]
        required :min, Integer

        # @!attribute quantity
        #   The units of the line in this tier. It is 0 when the quantity does not reach the
        #   tier.
        #
        #   @return [Integer]
        required :quantity, Integer

        # @!attribute unit_price
        #   The price of one unit in this tier, in the lowest unit of the add-on currency.
        #
        #   @return [Integer]
        required :unit_price, Integer

        # @!attribute max
        #   Null for the last tier.
        #
        #   @return [Integer, nil]
        optional :max, Integer, nil?: true

        # @!method initialize(amount:, min:, quantity:, unit_price:, max: nil)
        #   Some parameter documentations has been truncated, see
        #   {Dodopayments::Models::PriceBreakdown::Tier} for more details.
        #
        #   One tier of a [`PriceBreakdown`].
        #
        #   @param amount [Integer] `quantity` × `unit_price`, before discounts.
        #
        #   @param min [Integer]
        #
        #   @param quantity [Integer] The units of the line in this tier. It is 0 when the quantity does not reach the
        #
        #   @param unit_price [Integer] The price of one unit in this tier, in the lowest unit of the add-on currency.
        #
        #   @param max [Integer, nil] Null for the last tier.
      end
    end
  end
end

# frozen_string_literal: true

module Dodopayments
  module Models
    class AddonPriceTier < Dodopayments::Internal::Type::BaseModel
      # @!attribute min
      #   The first quantity of the tier. The first tier starts at 1.
      #
      #   @return [Integer]
      required :min, Integer

      # @!attribute unit_price
      #   The price of one unit in this tier, in the lowest unit of the add-on currency.
      #   It must be 0 or more.
      #
      #   @return [Integer]
      required :unit_price, Integer

      # @!attribute max
      #   The last quantity of the tier. Only the last tier has null, and it must have
      #   null.
      #
      #   @return [Integer, nil]
      optional :max, Integer, nil?: true

      # @!method initialize(min:, unit_price:, max: nil)
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::AddonPriceTier} for more details.
      #
      #   One tier of a Volume or Graduated add-on.
      #
      #   @param min [Integer] The first quantity of the tier. The first tier starts at 1.
      #
      #   @param unit_price [Integer] The price of one unit in this tier, in the lowest unit of the add-on currency. I
      #
      #   @param max [Integer, nil] The last quantity of the tier. Only the last tier has null, and it must have nul
    end
  end
end

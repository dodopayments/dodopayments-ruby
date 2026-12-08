# frozen_string_literal: true

module Dodopayments
  module Models
    class CheckoutAddon < Dodopayments::Internal::Type::BaseModel
      # @!attribute addon_id
      #
      #   @return [String]
      required :addon_id, String

      # @!attribute quantity
      #   Number of units of this addon.
      #
      #   @return [Integer]
      required :quantity, Integer

      # @!attribute max_quantity
      #   The maximum quantity of this add-on for this session, for one unit of the
      #   product. It replaces the add-on maximum. Omit it to keep the add-on maximum.
      #
      #   @return [Integer, nil]
      optional :max_quantity, Integer, nil?: true

      # @!attribute min_quantity
      #   The minimum quantity of this add-on for this session, for one unit of the
      #   product. It replaces the add-on minimum. Omit it to keep the add-on minimum.
      #
      #   @return [Integer, nil]
      optional :min_quantity, Integer, nil?: true

      # @!method initialize(addon_id:, quantity:, max_quantity: nil, min_quantity: nil)
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::CheckoutAddon} for more details.
      #
      #   One add-on of a checkout session line.
      #
      #   @param addon_id [String]
      #
      #   @param quantity [Integer] Number of units of this addon.
      #
      #   @param max_quantity [Integer, nil] The maximum quantity of this add-on for this session, for one unit of the produc
      #
      #   @param min_quantity [Integer, nil] The minimum quantity of this add-on for this session, for one unit of the produc
    end
  end
end

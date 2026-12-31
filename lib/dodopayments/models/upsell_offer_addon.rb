# frozen_string_literal: true

module Dodopayments
  module Models
    class UpsellOfferAddon < Dodopayments::Internal::Type::BaseModel
      # @!attribute addon_id
      #
      #   @return [String]
      required :addon_id, String

      # @!attribute default_quantity
      #   The quantity that the offer shows first.
      #
      #   @return [Integer]
      required :default_quantity, Integer

      # @!attribute max_quantity
      #
      #   @return [Integer]
      required :max_quantity, Integer

      # @!method initialize(addon_id:, default_quantity:, max_quantity:)
      #   An add-on that the customer can add to the offer product.
      #
      #   @param addon_id [String]
      #
      #   @param default_quantity [Integer] The quantity that the offer shows first.
      #
      #   @param max_quantity [Integer]
    end
  end
end

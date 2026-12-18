# frozen_string_literal: true

module Dodopayments
  module Models
    class AppliedDiscount < Dodopayments::Internal::Type::BaseModel
      # @!attribute amount
      #   The amount of the code: basis points for `percentage`, subunits for `flat`.
      #
      #   @return [Integer]
      required :amount, Integer

      # @!attribute amount_saved
      #   The deduction of this code on this line, in the response currency. The quote
      #   rounds each deduction alone. After a currency conversion or an adaptive fee, the
      #   sum can differ from the line discount by the rounding of the unit prices.
      #
      #   @return [Integer]
      required :amount_saved, Integer

      # @!attribute code
      #
      #   @return [String]
      required :code, String

      # @!attribute discount_id
      #
      #   @return [String]
      required :discount_id, String

      # @!attribute type
      #   `percentage` or `flat`.
      #
      #   @return [Symbol, Dodopayments::Models::DiscountType]
      required :type, enum: -> { Dodopayments::DiscountType }

      # @!attribute cycles
      #   The number of cycles of the code. `None` applies to each renewal.
      #
      #   @return [Integer, nil]
      optional :cycles, Integer, nil?: true

      # @!method initialize(amount:, amount_saved:, code:, discount_id:, type:, cycles: nil)
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::AppliedDiscount} for more details.
      #
      #   One code that changed a line, for the quote.
      #
      #   @param amount [Integer] The amount of the code: basis points for `percentage`, subunits for `flat`.
      #
      #   @param amount_saved [Integer] The deduction of this code on this line, in the response currency. The quote rou
      #
      #   @param code [String]
      #
      #   @param discount_id [String]
      #
      #   @param type [Symbol, Dodopayments::Models::DiscountType] `percentage` or `flat`.
      #
      #   @param cycles [Integer, nil] The number of cycles of the code. `None` applies to each renewal.
    end
  end
end

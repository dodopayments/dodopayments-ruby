# frozen_string_literal: true

module Dodopayments
  module Models
    class FuturePayment < Dodopayments::Internal::Type::BaseModel
      # @!attribute amount
      #   The amount of each renewal, including tax, in the response currency. A block
      #   after a code ends is an estimate: that renewal can round the price again, for
      #   example to a charm price.
      #
      #   @return [Integer]
      required :amount, Integer

      # @!attribute starts_at
      #   The date of the first renewal of the block.
      #
      #   @return [Date]
      required :starts_at, Date

      # @!attribute tax
      #   The tax in `amount`. It is an estimate when `amount` is an estimate.
      #
      #   @return [Integer]
      required :tax, Integer

      # @!attribute cycles
      #   The number of renewals at this amount. `None` has no end.
      #
      #   @return [Integer, nil]
      optional :cycles, Integer, nil?: true

      # @!method initialize(amount:, starts_at:, tax:, cycles: nil)
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::FuturePayment} for more details.
      #
      #   One block of renewals at the same amount. A new block starts each time a code
      #   ends.
      #
      #   @param amount [Integer] The amount of each renewal, including tax, in the response currency. A block aft
      #
      #   @param starts_at [Date] The date of the first renewal of the block.
      #
      #   @param tax [Integer] The tax in `amount`. It is an estimate when `amount` is an estimate.
      #
      #   @param cycles [Integer, nil] The number of renewals at this amount. `None` has no end.
    end
  end
end

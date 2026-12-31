# frozen_string_literal: true

module Dodopayments
  module Models
    class UpsellReportEdge < Dodopayments::Internal::Type::BaseModel
      # @!attribute count
      #
      #   @return [Integer]
      required :count, Integer

      # @!attribute from
      #   `start` or an offer ID.
      #
      #   @return [String]
      required :from, String

      # @!attribute to
      #   An offer ID, `ended`, or `open` for an offer with no result at this time.
      #
      #   @return [String]
      required :to, String

      # @!attribute outcome
      #   The result of the offer `from`: `accepted`, `declined`, `timed_out`, `skipped`,
      #   `failed` or `open`. `null` when `from` is `start`.
      #
      #   @return [String, nil]
      optional :outcome, String, nil?: true

      # @!method initialize(count:, from:, to:, outcome: nil)
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::UpsellReportEdge} for more details.
      #
      #   @param count [Integer]
      #
      #   @param from [String] `start` or an offer ID.
      #
      #   @param to [String] An offer ID, `ended`, or `open` for an offer with no result at this time.
      #
      #   @param outcome [String, nil] The result of the offer `from`: `accepted`, `declined`, `timed_out`, `skipped`,
    end
  end
end

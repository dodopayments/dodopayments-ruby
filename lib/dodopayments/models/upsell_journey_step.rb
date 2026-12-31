# frozen_string_literal: true

module Dodopayments
  module Models
    class UpsellJourneyStep < Dodopayments::Internal::Type::BaseModel
      # @!attribute created_at
      #
      #   @return [Time]
      required :created_at, Time

      # @!attribute currency
      #   The currency of the first payment.
      #
      #   @return [Symbol, Dodopayments::Models::Currency]
      required :currency, enum: -> { Dodopayments::Currency }

      # @!attribute offer_id
      #
      #   @return [String]
      required :offer_id, String

      # @!attribute outcome
      #   The state of one offer in a journey.
      #
      #   @return [Symbol, Dodopayments::Models::UpsellStepOutcome]
      required :outcome, enum: -> { Dodopayments::UpsellStepOutcome }

      # @!attribute payment_ids
      #   Each payment of the offer, also a failed one. The oldest comes first.
      #
      #   @return [Array<String>]
      required :payment_ids, Dodopayments::Internal::Type::ArrayOf[String]

      # @!attribute seq
      #   The position of the offer in the journey. The first offer has `1`.
      #
      #   @return [Integer]
      required :seq, Integer

      # @!attribute updated_at
      #
      #   @return [Time]
      required :updated_at, Time

      # @!attribute pay_mode
      #   `null` for an offer that the customer did not see.
      #
      #   @return [Symbol, Dodopayments::Models::UpsellPayMode, nil]
      optional :pay_mode, enum: -> { Dodopayments::UpsellPayMode }, nil?: true

      # @!attribute quote_total
      #   The price that the customer saw, with tax, in the smallest unit of `currency`.
      #
      #   @return [Integer, nil]
      optional :quote_total, Integer, nil?: true

      # @!method initialize(created_at:, currency:, offer_id:, outcome:, payment_ids:, seq:, updated_at:, pay_mode: nil, quote_total: nil)
      #   @param created_at [Time]
      #
      #   @param currency [Symbol, Dodopayments::Models::Currency] The currency of the first payment.
      #
      #   @param offer_id [String]
      #
      #   @param outcome [Symbol, Dodopayments::Models::UpsellStepOutcome] The state of one offer in a journey.
      #
      #   @param payment_ids [Array<String>] Each payment of the offer, also a failed one. The oldest comes first.
      #
      #   @param seq [Integer] The position of the offer in the journey. The first offer has `1`.
      #
      #   @param updated_at [Time]
      #
      #   @param pay_mode [Symbol, Dodopayments::Models::UpsellPayMode, nil] `null` for an offer that the customer did not see.
      #
      #   @param quote_total [Integer, nil] The price that the customer saw, with tax, in the smallest unit of `currency`.
    end
  end
end

# frozen_string_literal: true

module Dodopayments
  module Models
    class UpsellReportOffer < Dodopayments::Internal::Type::BaseModel
      # @!attribute accepted
      #
      #   @return [Integer]
      required :accepted, Integer

      # @!attribute declined
      #   How many customers selected "No thanks".
      #
      #   @return [Integer]
      required :declined, Integer

      # @!attribute failed
      #
      #   @return [Integer]
      required :failed, Integer

      # @!attribute kind
      #   `purchase` sells one more product. `upgrade` replaces the subscription of the
      #   first payment.
      #
      #   @return [Symbol, Dodopayments::Models::UpsellOfferKind]
      required :kind, enum: -> { Dodopayments::UpsellOfferKind }

      # @!attribute offer_id
      #
      #   @return [String]
      required :offer_id, String

      # @!attribute open_
      #   The offers with no result at this time.
      #
      #   @return [Integer]
      required :open_, Integer, api_name: :open

      # @!attribute product_id
      #
      #   @return [String]
      required :product_id, String

      # @!attribute revenue
      #   One item for each currency.
      #
      #   @return [Array<Dodopayments::Models::UpsellReportRevenue>]
      required :revenue, -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::UpsellReportRevenue] }

      # @!attribute shown
      #   How many customers saw the offer. It includes each result other than `skipped`.
      #
      #   @return [Integer]
      required :shown, Integer

      # @!attribute skipped
      #
      #   @return [Integer]
      required :skipped, Integer

      # @!attribute timed_out
      #
      #   @return [Integer]
      required :timed_out, Integer

      # @!attribute condition
      #   A customer who does not match the condition skips the offer.
      #
      #   @return [Dodopayments::Models::UpsellOfferCondition::OneClickAvailable, Dodopayments::Models::UpsellOfferCondition::CountryIn, Dodopayments::Models::UpsellOfferCondition::ProductBoughtIn, nil]
      optional :condition, union: -> { Dodopayments::UpsellOfferCondition }, nil?: true

      # @!attribute product_name
      #
      #   @return [String, nil]
      optional :product_name, String, nil?: true

      # @!attribute take_rate
      #   `accepted` divided by `shown`, from 0 to 1. `null` when no customer saw the
      #   offer.
      #
      #   @return [Float, nil]
      optional :take_rate, Float, nil?: true

      # @!method initialize(accepted:, declined:, failed:, kind:, offer_id:, open_:, product_id:, revenue:, shown:, skipped:, timed_out:, condition: nil, product_name: nil, take_rate: nil)
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::UpsellReportOffer} for more details.
      #
      #   @param accepted [Integer]
      #
      #   @param declined [Integer] How many customers selected "No thanks".
      #
      #   @param failed [Integer]
      #
      #   @param kind [Symbol, Dodopayments::Models::UpsellOfferKind] `purchase` sells one more product. `upgrade` replaces the subscription of the fi
      #
      #   @param offer_id [String]
      #
      #   @param open_ [Integer] The offers with no result at this time.
      #
      #   @param product_id [String]
      #
      #   @param revenue [Array<Dodopayments::Models::UpsellReportRevenue>] One item for each currency.
      #
      #   @param shown [Integer] How many customers saw the offer. It includes each result other than `skipped`.
      #
      #   @param skipped [Integer]
      #
      #   @param timed_out [Integer]
      #
      #   @param condition [Dodopayments::Models::UpsellOfferCondition::OneClickAvailable, Dodopayments::Models::UpsellOfferCondition::CountryIn, Dodopayments::Models::UpsellOfferCondition::ProductBoughtIn, nil] A customer who does not match the condition skips the offer.
      #
      #   @param product_name [String, nil]
      #
      #   @param take_rate [Float, nil] `accepted` divided by `shown`, from 0 to 1. `null` when no customer saw the offe
    end
  end
end

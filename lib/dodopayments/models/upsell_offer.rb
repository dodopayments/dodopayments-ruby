# frozen_string_literal: true

module Dodopayments
  module Models
    class UpsellOffer < Dodopayments::Internal::Type::BaseModel
      # @!attribute id
      #   The ID of the offer. Each save of the draft gives new IDs.
      #
      #   @return [String]
      required :id, String

      # @!attribute addons
      #
      #   @return [Array<Dodopayments::Models::UpsellOfferAddon>]
      required :addons, -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::UpsellOfferAddon] }

      # @!attribute kind
      #   `purchase` sells one more product. `upgrade` replaces the subscription of the
      #   first payment.
      #
      #   @return [Symbol, Dodopayments::Models::UpsellOfferKind]
      required :kind, enum: -> { Dodopayments::UpsellOfferKind }

      # @!attribute product_id
      #
      #   @return [String]
      required :product_id, String

      # @!attribute accepted
      #   The ID of the next offer after an accept.
      #
      #   @return [String, nil]
      optional :accepted, String, nil?: true

      # @!attribute condition
      #   A customer who does not match the condition skips the offer.
      #
      #   @return [Dodopayments::Models::UpsellOfferCondition::OneClickAvailable, Dodopayments::Models::UpsellOfferCondition::CountryIn, Dodopayments::Models::UpsellOfferCondition::ProductBoughtIn, nil]
      optional :condition, union: -> { Dodopayments::UpsellOfferCondition }, nil?: true

      # @!attribute declined
      #   The ID of the next offer after a decline, a skip or a timeout.
      #
      #   @return [String, nil]
      optional :declined, String, nil?: true

      # @!attribute discount_id
      #
      #   @return [String, nil]
      optional :discount_id, String, nil?: true

      # @!attribute headline
      #
      #   @return [String, nil]
      optional :headline, String, nil?: true

      # @!attribute timer_seconds
      #   `null` means that the offer has no timer.
      #
      #   @return [Integer, nil]
      optional :timer_seconds, Integer, nil?: true

      # @!method initialize(id:, addons:, kind:, product_id:, accepted: nil, condition: nil, declined: nil, discount_id: nil, headline: nil, timer_seconds: nil)
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::UpsellOffer} for more details.
      #
      #   An offer of a version. A client can send the IDs back as the keys of a draft.
      #
      #   @param id [String] The ID of the offer. Each save of the draft gives new IDs.
      #
      #   @param addons [Array<Dodopayments::Models::UpsellOfferAddon>]
      #
      #   @param kind [Symbol, Dodopayments::Models::UpsellOfferKind] `purchase` sells one more product. `upgrade` replaces the subscription of the fi
      #
      #   @param product_id [String]
      #
      #   @param accepted [String, nil] The ID of the next offer after an accept.
      #
      #   @param condition [Dodopayments::Models::UpsellOfferCondition::OneClickAvailable, Dodopayments::Models::UpsellOfferCondition::CountryIn, Dodopayments::Models::UpsellOfferCondition::ProductBoughtIn, nil] A customer who does not match the condition skips the offer.
      #
      #   @param declined [String, nil] The ID of the next offer after a decline, a skip or a timeout.
      #
      #   @param discount_id [String, nil]
      #
      #   @param headline [String, nil]
      #
      #   @param timer_seconds [Integer, nil] `null` means that the offer has no timer.
    end
  end
end

# frozen_string_literal: true

module Dodopayments
  module Models
    class UpsellDraftOffer < Dodopayments::Internal::Type::BaseModel
      # @!attribute key
      #   The name of the offer in this request. The server gives each saved offer a new
      #   ID.
      #
      #   @return [String]
      required :key, String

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
      #   The key of the next offer after an accept. Only the first offer can have it.
      #
      #   @return [String, nil]
      optional :accepted, String, nil?: true

      # @!attribute addons
      #
      #   @return [Array<Dodopayments::Models::UpsellOfferAddon>, nil]
      optional :addons, -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::UpsellOfferAddon] }

      # @!attribute condition
      #   A customer who does not match the condition skips the offer.
      #
      #   @return [Dodopayments::Models::UpsellOfferCondition::OneClickAvailable, Dodopayments::Models::UpsellOfferCondition::CountryIn, Dodopayments::Models::UpsellOfferCondition::ProductBoughtIn, nil]
      optional :condition, union: -> { Dodopayments::UpsellOfferCondition }, nil?: true

      # @!attribute declined
      #   The key of the next offer after a decline, a skip or a timeout. Only the first
      #   offer can have it.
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
      #   300, 600 or 900 seconds. `null` means that the offer has no timer.
      #
      #   @return [Integer, nil]
      optional :timer_seconds, Integer, nil?: true

      # @!method initialize(key:, kind:, product_id:, accepted: nil, addons: nil, condition: nil, declined: nil, discount_id: nil, headline: nil, timer_seconds: nil)
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::UpsellDraftOffer} for more details.
      #
      #   @param key [String] The name of the offer in this request. The server gives each saved offer a new I
      #
      #   @param kind [Symbol, Dodopayments::Models::UpsellOfferKind] `purchase` sells one more product. `upgrade` replaces the subscription of the fi
      #
      #   @param product_id [String]
      #
      #   @param accepted [String, nil] The key of the next offer after an accept. Only the first offer can have it.
      #
      #   @param addons [Array<Dodopayments::Models::UpsellOfferAddon>]
      #
      #   @param condition [Dodopayments::Models::UpsellOfferCondition::OneClickAvailable, Dodopayments::Models::UpsellOfferCondition::CountryIn, Dodopayments::Models::UpsellOfferCondition::ProductBoughtIn, nil] A customer who does not match the condition skips the offer.
      #
      #   @param declined [String, nil] The key of the next offer after a decline, a skip or a timeout. Only the first o
      #
      #   @param discount_id [String, nil]
      #
      #   @param headline [String, nil]
      #
      #   @param timer_seconds [Integer, nil] 300, 600 or 900 seconds. `null` means that the offer has no timer.
    end
  end
end

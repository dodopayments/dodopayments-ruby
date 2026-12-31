# frozen_string_literal: true

module Dodopayments
  module Models
    class UpsellFunnelVersion < Dodopayments::Internal::Type::BaseModel
      # @!attribute id
      #
      #   @return [String]
      required :id, String

      # @!attribute offers
      #
      #   @return [Array<Dodopayments::Models::UpsellOffer>]
      required :offers, -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::UpsellOffer] }

      # @!attribute triggers
      #
      #   @return [Array<Dodopayments::Models::UpsellFunnelTrigger>]
      required :triggers, -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::UpsellFunnelTrigger] }

      # @!attribute version_no
      #
      #   @return [Integer]
      required :version_no, Integer

      # @!attribute first_offer
      #   The ID of the first offer.
      #
      #   @return [String, nil]
      optional :first_offer, String, nil?: true

      # @!attribute published_at
      #   `null` for a draft.
      #
      #   @return [Time, nil]
      optional :published_at, Time, nil?: true

      # @!method initialize(id:, offers:, triggers:, version_no:, first_offer: nil, published_at: nil)
      #   @param id [String]
      #
      #   @param offers [Array<Dodopayments::Models::UpsellOffer>]
      #
      #   @param triggers [Array<Dodopayments::Models::UpsellFunnelTrigger>]
      #
      #   @param version_no [Integer]
      #
      #   @param first_offer [String, nil] The ID of the first offer.
      #
      #   @param published_at [Time, nil] `null` for a draft.
    end
  end
end

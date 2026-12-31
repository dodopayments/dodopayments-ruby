# frozen_string_literal: true

module Dodopayments
  module Models
    class UpsellFunnelDraft < Dodopayments::Internal::Type::BaseModel
      # @!attribute offers
      #
      #   @return [Array<Dodopayments::Models::UpsellDraftOffer>]
      required :offers, -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::UpsellDraftOffer] }

      # @!attribute triggers
      #   One or more products, or exactly one collection.
      #
      #   @return [Array<Dodopayments::Models::UpsellFunnelTrigger>]
      required :triggers, -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::UpsellFunnelTrigger] }

      # @!attribute first_offer
      #   The key of the first offer. Necessary when the draft has offers.
      #
      #   @return [String, nil]
      optional :first_offer, String, nil?: true

      # @!method initialize(offers:, triggers:, first_offer: nil)
      #   The full draft of a funnel. It replaces the stored draft.
      #
      #   @param offers [Array<Dodopayments::Models::UpsellDraftOffer>]
      #
      #   @param triggers [Array<Dodopayments::Models::UpsellFunnelTrigger>] One or more products, or exactly one collection.
      #
      #   @param first_offer [String, nil] The key of the first offer. Necessary when the draft has offers.
    end
  end
end

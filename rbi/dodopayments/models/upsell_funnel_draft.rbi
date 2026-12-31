# typed: strong

module Dodopayments
  module Models
    class UpsellFunnelDraft < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::UpsellFunnelDraft,
            Dodopayments::Internal::AnyHash
          )
        end

      sig { returns(T::Array[Dodopayments::UpsellDraftOffer]) }
      attr_accessor :offers

      # One or more products, or exactly one collection.
      sig { returns(T::Array[Dodopayments::UpsellFunnelTrigger]) }
      attr_accessor :triggers

      # The key of the first offer. Necessary when the draft has offers.
      sig { returns(T.nilable(String)) }
      attr_accessor :first_offer

      # The full draft of a funnel. It replaces the stored draft.
      sig do
        params(
          offers: T::Array[Dodopayments::UpsellDraftOffer::OrHash],
          triggers: T::Array[Dodopayments::UpsellFunnelTrigger::OrHash],
          first_offer: T.nilable(String)
        ).returns(T.attached_class)
      end
      def self.new(
        offers:,
        # One or more products, or exactly one collection.
        triggers:,
        # The key of the first offer. Necessary when the draft has offers.
        first_offer: nil
      )
      end

      sig do
        override.returns(
          {
            offers: T::Array[Dodopayments::UpsellDraftOffer],
            triggers: T::Array[Dodopayments::UpsellFunnelTrigger],
            first_offer: T.nilable(String)
          }
        )
      end
      def to_hash
      end
    end
  end
end

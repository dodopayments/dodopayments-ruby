# typed: strong

module Dodopayments
  module Models
    class UpsellOffer < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Dodopayments::UpsellOffer, Dodopayments::Internal::AnyHash)
        end

      # The ID of the offer. Each save of the draft gives new IDs.
      sig { returns(String) }
      attr_accessor :id

      sig { returns(T::Array[Dodopayments::UpsellOfferAddon]) }
      attr_accessor :addons

      # `purchase` sells one more product. `upgrade` replaces the subscription of the
      # first payment.
      sig { returns(Dodopayments::UpsellOfferKind::TaggedSymbol) }
      attr_accessor :kind

      sig { returns(String) }
      attr_accessor :product_id

      # The ID of the next offer after an accept.
      sig { returns(T.nilable(String)) }
      attr_accessor :accepted

      # A customer who does not match the condition skips the offer.
      sig { returns(T.nilable(Dodopayments::UpsellOfferCondition::Variants)) }
      attr_accessor :condition

      # The ID of the next offer after a decline, a skip or a timeout.
      sig { returns(T.nilable(String)) }
      attr_accessor :declined

      sig { returns(T.nilable(String)) }
      attr_accessor :discount_id

      sig { returns(T.nilable(String)) }
      attr_accessor :headline

      # `null` means that the offer has no timer.
      sig { returns(T.nilable(Integer)) }
      attr_accessor :timer_seconds

      # An offer of a version. A client can send the IDs back as the keys of a draft.
      sig do
        params(
          id: String,
          addons: T::Array[Dodopayments::UpsellOfferAddon::OrHash],
          kind: Dodopayments::UpsellOfferKind::OrSymbol,
          product_id: String,
          accepted: T.nilable(String),
          condition:
            T.nilable(
              T.any(
                Dodopayments::UpsellOfferCondition::OneClickAvailable::OrHash,
                Dodopayments::UpsellOfferCondition::CountryIn::OrHash,
                Dodopayments::UpsellOfferCondition::ProductBoughtIn::OrHash
              )
            ),
          declined: T.nilable(String),
          discount_id: T.nilable(String),
          headline: T.nilable(String),
          timer_seconds: T.nilable(Integer)
        ).returns(T.attached_class)
      end
      def self.new(
        # The ID of the offer. Each save of the draft gives new IDs.
        id:,
        addons:,
        # `purchase` sells one more product. `upgrade` replaces the subscription of the
        # first payment.
        kind:,
        product_id:,
        # The ID of the next offer after an accept.
        accepted: nil,
        # A customer who does not match the condition skips the offer.
        condition: nil,
        # The ID of the next offer after a decline, a skip or a timeout.
        declined: nil,
        discount_id: nil,
        headline: nil,
        # `null` means that the offer has no timer.
        timer_seconds: nil
      )
      end

      sig do
        override.returns(
          {
            id: String,
            addons: T::Array[Dodopayments::UpsellOfferAddon],
            kind: Dodopayments::UpsellOfferKind::TaggedSymbol,
            product_id: String,
            accepted: T.nilable(String),
            condition: T.nilable(Dodopayments::UpsellOfferCondition::Variants),
            declined: T.nilable(String),
            discount_id: T.nilable(String),
            headline: T.nilable(String),
            timer_seconds: T.nilable(Integer)
          }
        )
      end
      def to_hash
      end
    end
  end
end

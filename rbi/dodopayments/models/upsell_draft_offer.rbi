# typed: strong

module Dodopayments
  module Models
    class UpsellDraftOffer < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Dodopayments::UpsellDraftOffer, Dodopayments::Internal::AnyHash)
        end

      # The name of the offer in this request. The server gives each saved offer a new
      # ID.
      sig { returns(String) }
      attr_accessor :key

      # `purchase` sells one more product. `upgrade` replaces the subscription of the
      # first payment.
      sig { returns(Dodopayments::UpsellOfferKind::OrSymbol) }
      attr_accessor :kind

      sig { returns(String) }
      attr_accessor :product_id

      # The key of the next offer after an accept. Only the first offer can have it.
      sig { returns(T.nilable(String)) }
      attr_accessor :accepted

      sig { returns(T.nilable(T::Array[Dodopayments::UpsellOfferAddon])) }
      attr_reader :addons

      sig do
        params(addons: T::Array[Dodopayments::UpsellOfferAddon::OrHash]).void
      end
      attr_writer :addons

      # A customer who does not match the condition skips the offer.
      sig do
        returns(
          T.nilable(
            T.any(
              Dodopayments::UpsellOfferCondition::OneClickAvailable,
              Dodopayments::UpsellOfferCondition::CountryIn,
              Dodopayments::UpsellOfferCondition::ProductBoughtIn
            )
          )
        )
      end
      attr_accessor :condition

      # The key of the next offer after a decline, a skip or a timeout. Only the first
      # offer can have it.
      sig { returns(T.nilable(String)) }
      attr_accessor :declined

      sig { returns(T.nilable(String)) }
      attr_accessor :discount_id

      sig { returns(T.nilable(String)) }
      attr_accessor :headline

      # 300, 600 or 900 seconds. `null` means that the offer has no timer.
      sig { returns(T.nilable(Integer)) }
      attr_accessor :timer_seconds

      sig do
        params(
          key: String,
          kind: Dodopayments::UpsellOfferKind::OrSymbol,
          product_id: String,
          accepted: T.nilable(String),
          addons: T::Array[Dodopayments::UpsellOfferAddon::OrHash],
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
        # The name of the offer in this request. The server gives each saved offer a new
        # ID.
        key:,
        # `purchase` sells one more product. `upgrade` replaces the subscription of the
        # first payment.
        kind:,
        product_id:,
        # The key of the next offer after an accept. Only the first offer can have it.
        accepted: nil,
        addons: nil,
        # A customer who does not match the condition skips the offer.
        condition: nil,
        # The key of the next offer after a decline, a skip or a timeout. Only the first
        # offer can have it.
        declined: nil,
        discount_id: nil,
        headline: nil,
        # 300, 600 or 900 seconds. `null` means that the offer has no timer.
        timer_seconds: nil
      )
      end

      sig do
        override.returns(
          {
            key: String,
            kind: Dodopayments::UpsellOfferKind::OrSymbol,
            product_id: String,
            accepted: T.nilable(String),
            addons: T::Array[Dodopayments::UpsellOfferAddon],
            condition:
              T.nilable(
                T.any(
                  Dodopayments::UpsellOfferCondition::OneClickAvailable,
                  Dodopayments::UpsellOfferCondition::CountryIn,
                  Dodopayments::UpsellOfferCondition::ProductBoughtIn
                )
              ),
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

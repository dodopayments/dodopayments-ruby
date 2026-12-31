# typed: strong

module Dodopayments
  module Models
    class UpsellReportOffer < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::UpsellReportOffer,
            Dodopayments::Internal::AnyHash
          )
        end

      sig { returns(Integer) }
      attr_accessor :accepted

      # How many customers selected "No thanks".
      sig { returns(Integer) }
      attr_accessor :declined

      sig { returns(Integer) }
      attr_accessor :failed

      # `purchase` sells one more product. `upgrade` replaces the subscription of the
      # first payment.
      sig { returns(Dodopayments::UpsellOfferKind::TaggedSymbol) }
      attr_accessor :kind

      sig { returns(String) }
      attr_accessor :offer_id

      # The offers with no result at this time.
      sig { returns(Integer) }
      attr_accessor :open_

      sig { returns(String) }
      attr_accessor :product_id

      # One item for each currency.
      sig { returns(T::Array[Dodopayments::UpsellReportRevenue]) }
      attr_accessor :revenue

      # How many customers saw the offer. It includes each result other than `skipped`.
      sig { returns(Integer) }
      attr_accessor :shown

      sig { returns(Integer) }
      attr_accessor :skipped

      sig { returns(Integer) }
      attr_accessor :timed_out

      # A customer who does not match the condition skips the offer.
      sig { returns(T.nilable(Dodopayments::UpsellOfferCondition::Variants)) }
      attr_accessor :condition

      sig { returns(T.nilable(String)) }
      attr_accessor :product_name

      # `accepted` divided by `shown`, from 0 to 1. `null` when no customer saw the
      # offer.
      sig { returns(T.nilable(Float)) }
      attr_accessor :take_rate

      sig do
        params(
          accepted: Integer,
          declined: Integer,
          failed: Integer,
          kind: Dodopayments::UpsellOfferKind::OrSymbol,
          offer_id: String,
          open_: Integer,
          product_id: String,
          revenue: T::Array[Dodopayments::UpsellReportRevenue::OrHash],
          shown: Integer,
          skipped: Integer,
          timed_out: Integer,
          condition:
            T.nilable(
              T.any(
                Dodopayments::UpsellOfferCondition::OneClickAvailable::OrHash,
                Dodopayments::UpsellOfferCondition::CountryIn::OrHash,
                Dodopayments::UpsellOfferCondition::ProductBoughtIn::OrHash
              )
            ),
          product_name: T.nilable(String),
          take_rate: T.nilable(Float)
        ).returns(T.attached_class)
      end
      def self.new(
        accepted:,
        # How many customers selected "No thanks".
        declined:,
        failed:,
        # `purchase` sells one more product. `upgrade` replaces the subscription of the
        # first payment.
        kind:,
        offer_id:,
        # The offers with no result at this time.
        open_:,
        product_id:,
        # One item for each currency.
        revenue:,
        # How many customers saw the offer. It includes each result other than `skipped`.
        shown:,
        skipped:,
        timed_out:,
        # A customer who does not match the condition skips the offer.
        condition: nil,
        product_name: nil,
        # `accepted` divided by `shown`, from 0 to 1. `null` when no customer saw the
        # offer.
        take_rate: nil
      )
      end

      sig do
        override.returns(
          {
            accepted: Integer,
            declined: Integer,
            failed: Integer,
            kind: Dodopayments::UpsellOfferKind::TaggedSymbol,
            offer_id: String,
            open_: Integer,
            product_id: String,
            revenue: T::Array[Dodopayments::UpsellReportRevenue],
            shown: Integer,
            skipped: Integer,
            timed_out: Integer,
            condition: T.nilable(Dodopayments::UpsellOfferCondition::Variants),
            product_name: T.nilable(String),
            take_rate: T.nilable(Float)
          }
        )
      end
      def to_hash
      end
    end
  end
end

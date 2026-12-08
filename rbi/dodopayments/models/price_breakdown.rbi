# typed: strong

module Dodopayments
  module Models
    class PriceBreakdown < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Dodopayments::PriceBreakdown, Dodopayments::Internal::AnyHash)
        end

      # The currency of the tier prices and amounts: the add-on currency.
      sig { returns(Dodopayments::Currency::TaggedSymbol) }
      attr_accessor :currency

      # The pricing model of the line. It is `volume` or `graduated`.
      sig { returns(Dodopayments::AddonPricingModel::TaggedSymbol) }
      attr_accessor :model

      # All the tiers of the add-on when the price was calculated, in the order of
      # `min`.
      sig { returns(T::Array[Dodopayments::PriceBreakdown::Tier]) }
      attr_accessor :tiers

      # The tiers that set the price of a Volume or Graduated line, with the quantity
      # and the amount of each tier.
      sig do
        params(
          currency: Dodopayments::Currency::OrSymbol,
          model: Dodopayments::AddonPricingModel::OrSymbol,
          tiers: T::Array[Dodopayments::PriceBreakdown::Tier::OrHash]
        ).returns(T.attached_class)
      end
      def self.new(
        # The currency of the tier prices and amounts: the add-on currency.
        currency:,
        # The pricing model of the line. It is `volume` or `graduated`.
        model:,
        # All the tiers of the add-on when the price was calculated, in the order of
        # `min`.
        tiers:
      )
      end

      sig do
        override.returns(
          {
            currency: Dodopayments::Currency::TaggedSymbol,
            model: Dodopayments::AddonPricingModel::TaggedSymbol,
            tiers: T::Array[Dodopayments::PriceBreakdown::Tier]
          }
        )
      end
      def to_hash
      end

      class Tier < Dodopayments::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::PriceBreakdown::Tier,
              Dodopayments::Internal::AnyHash
            )
          end

        # `quantity` × `unit_price`, before discounts.
        sig { returns(Integer) }
        attr_accessor :amount

        sig { returns(Integer) }
        attr_accessor :min

        # The units of the line in this tier. It is 0 when the quantity does not reach the
        # tier.
        sig { returns(Integer) }
        attr_accessor :quantity

        # The price of one unit in this tier, in the lowest unit of the add-on currency.
        sig { returns(Integer) }
        attr_accessor :unit_price

        # Null for the last tier.
        sig { returns(T.nilable(Integer)) }
        attr_accessor :max

        # One tier of a [`PriceBreakdown`].
        sig do
          params(
            amount: Integer,
            min: Integer,
            quantity: Integer,
            unit_price: Integer,
            max: T.nilable(Integer)
          ).returns(T.attached_class)
        end
        def self.new(
          # `quantity` × `unit_price`, before discounts.
          amount:,
          min:,
          # The units of the line in this tier. It is 0 when the quantity does not reach the
          # tier.
          quantity:,
          # The price of one unit in this tier, in the lowest unit of the add-on currency.
          unit_price:,
          # Null for the last tier.
          max: nil
        )
        end

        sig do
          override.returns(
            {
              amount: Integer,
              min: Integer,
              quantity: Integer,
              unit_price: Integer,
              max: T.nilable(Integer)
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end

# typed: strong

module Dodopayments
  module Models
    class AddonPriceTier < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Dodopayments::AddonPriceTier, Dodopayments::Internal::AnyHash)
        end

      # The first quantity of the tier. The first tier starts at 1.
      sig { returns(Integer) }
      attr_accessor :min

      # The price of one unit in this tier, in the lowest unit of the add-on currency.
      # It must be 0 or more.
      sig { returns(Integer) }
      attr_accessor :unit_price

      # The last quantity of the tier. Only the last tier has null, and it must have
      # null.
      sig { returns(T.nilable(Integer)) }
      attr_accessor :max

      # One tier of a Volume or Graduated add-on.
      sig do
        params(
          min: Integer,
          unit_price: Integer,
          max: T.nilable(Integer)
        ).returns(T.attached_class)
      end
      def self.new(
        # The first quantity of the tier. The first tier starts at 1.
        min:,
        # The price of one unit in this tier, in the lowest unit of the add-on currency.
        # It must be 0 or more.
        unit_price:,
        # The last quantity of the tier. Only the last tier has null, and it must have
        # null.
        max: nil
      )
      end

      sig do
        override.returns(
          { min: Integer, unit_price: Integer, max: T.nilable(Integer) }
        )
      end
      def to_hash
      end
    end
  end
end

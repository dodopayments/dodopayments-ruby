# typed: strong

module Dodopayments
  module Models
    class CheckoutAddon < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Dodopayments::CheckoutAddon, Dodopayments::Internal::AnyHash)
        end

      sig { returns(String) }
      attr_accessor :addon_id

      # Number of units of this addon.
      sig { returns(Integer) }
      attr_accessor :quantity

      # The maximum quantity of this add-on for this session, for one unit of the
      # product. It replaces the add-on maximum. Omit it to keep the add-on maximum.
      sig { returns(T.nilable(Integer)) }
      attr_accessor :max_quantity

      # The minimum quantity of this add-on for this session, for one unit of the
      # product. It replaces the add-on minimum. Omit it to keep the add-on minimum.
      sig { returns(T.nilable(Integer)) }
      attr_accessor :min_quantity

      # One add-on of a checkout session line.
      sig do
        params(
          addon_id: String,
          quantity: Integer,
          max_quantity: T.nilable(Integer),
          min_quantity: T.nilable(Integer)
        ).returns(T.attached_class)
      end
      def self.new(
        addon_id:,
        # Number of units of this addon.
        quantity:,
        # The maximum quantity of this add-on for this session, for one unit of the
        # product. It replaces the add-on maximum. Omit it to keep the add-on maximum.
        max_quantity: nil,
        # The minimum quantity of this add-on for this session, for one unit of the
        # product. It replaces the add-on minimum. Omit it to keep the add-on minimum.
        min_quantity: nil
      )
      end

      sig do
        override.returns(
          {
            addon_id: String,
            quantity: Integer,
            max_quantity: T.nilable(Integer),
            min_quantity: T.nilable(Integer)
          }
        )
      end
      def to_hash
      end
    end
  end
end

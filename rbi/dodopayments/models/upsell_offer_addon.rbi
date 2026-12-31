# typed: strong

module Dodopayments
  module Models
    class UpsellOfferAddon < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Dodopayments::UpsellOfferAddon, Dodopayments::Internal::AnyHash)
        end

      sig { returns(String) }
      attr_accessor :addon_id

      # The quantity that the offer shows first.
      sig { returns(Integer) }
      attr_accessor :default_quantity

      sig { returns(Integer) }
      attr_accessor :max_quantity

      # An add-on that the customer can add to the offer product.
      sig do
        params(
          addon_id: String,
          default_quantity: Integer,
          max_quantity: Integer
        ).returns(T.attached_class)
      end
      def self.new(
        addon_id:,
        # The quantity that the offer shows first.
        default_quantity:,
        max_quantity:
      )
      end

      sig do
        override.returns(
          { addon_id: String, default_quantity: Integer, max_quantity: Integer }
        )
      end
      def to_hash
      end
    end
  end
end

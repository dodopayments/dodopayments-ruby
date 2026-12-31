# typed: strong

module Dodopayments
  module Models
    class UpsellUpgradeProduct < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::UpsellUpgradeProduct,
            Dodopayments::Internal::AnyHash
          )
        end

      sig { returns(String) }
      attr_accessor :product_id

      sig { returns(T.nilable(String)) }
      attr_accessor :name

      sig do
        params(product_id: String, name: T.nilable(String)).returns(
          T.attached_class
        )
      end
      def self.new(product_id:, name: nil)
      end

      sig { override.returns({ product_id: String, name: T.nilable(String) }) }
      def to_hash
      end
    end
  end
end

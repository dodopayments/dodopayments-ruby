# typed: strong

module Dodopayments
  module Models
    class UpsellLiveProduct < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::UpsellLiveProduct,
            Dodopayments::Internal::AnyHash
          )
        end

      sig { returns(String) }
      attr_accessor :funnel_id

      sig { returns(String) }
      attr_accessor :funnel_name

      sig { returns(String) }
      attr_accessor :product_id

      # The trigger collection, when the funnel holds the product through a collection.
      sig { returns(T.nilable(String)) }
      attr_accessor :collection_id

      sig do
        params(
          funnel_id: String,
          funnel_name: String,
          product_id: String,
          collection_id: T.nilable(String)
        ).returns(T.attached_class)
      end
      def self.new(
        funnel_id:,
        funnel_name:,
        product_id:,
        # The trigger collection, when the funnel holds the product through a collection.
        collection_id: nil
      )
      end

      sig do
        override.returns(
          {
            funnel_id: String,
            funnel_name: String,
            product_id: String,
            collection_id: T.nilable(String)
          }
        )
      end
      def to_hash
      end
    end
  end
end

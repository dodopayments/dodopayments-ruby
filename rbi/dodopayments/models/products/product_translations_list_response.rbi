# typed: strong

module Dodopayments
  module Models
    ProductTranslationsListResponse = Products::ProductTranslationsListResponse

    module Products
      class ProductTranslationsListResponse < Dodopayments::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::Products::ProductTranslationsListResponse,
              Dodopayments::Internal::AnyHash
            )
          end

        sig { returns(T::Array[Dodopayments::Products::ProductTranslation]) }
        attr_accessor :items

        # The translations of a product.
        sig do
          params(
            items: T::Array[Dodopayments::Products::ProductTranslation::OrHash]
          ).returns(T.attached_class)
        end
        def self.new(items:)
        end

        sig do
          override.returns(
            { items: T::Array[Dodopayments::Products::ProductTranslation] }
          )
        end
        def to_hash
        end
      end
    end
  end
end

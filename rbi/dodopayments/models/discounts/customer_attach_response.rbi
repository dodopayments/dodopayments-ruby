# typed: strong

module Dodopayments
  module Models
    module Discounts
      class CustomerAttachResponse < Dodopayments::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::Models::Discounts::CustomerAttachResponse,
              Dodopayments::Internal::AnyHash
            )
          end

        sig { returns(T::Array[Dodopayments::Discounts::DiscountCustomer]) }
        attr_accessor :items

        sig do
          params(
            items: T::Array[Dodopayments::Discounts::DiscountCustomer::OrHash]
          ).returns(T.attached_class)
        end
        def self.new(items:)
        end

        sig do
          override.returns(
            { items: T::Array[Dodopayments::Discounts::DiscountCustomer] }
          )
        end
        def to_hash
        end
      end
    end
  end
end

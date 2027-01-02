# typed: strong

module Dodopayments
  module Models
    module Discounts
      class CustomerDetachParams < Dodopayments::Internal::Type::BaseModel
        extend Dodopayments::Internal::Type::RequestParameters::Converter
        include Dodopayments::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::Discounts::CustomerDetachParams,
              Dodopayments::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :discount_id

        sig { returns(String) }
        attr_accessor :customer_id

        sig do
          params(
            discount_id: String,
            customer_id: String,
            request_options: Dodopayments::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(discount_id:, customer_id:, request_options: {})
        end

        sig do
          override.returns(
            {
              discount_id: String,
              customer_id: String,
              request_options: Dodopayments::RequestOptions
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end

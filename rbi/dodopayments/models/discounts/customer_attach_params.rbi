# typed: strong

module Dodopayments
  module Models
    module Discounts
      class CustomerAttachParams < Dodopayments::Internal::Type::BaseModel
        extend Dodopayments::Internal::Type::RequestParameters::Converter
        include Dodopayments::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::Discounts::CustomerAttachParams,
              Dodopayments::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :discount_id

        # Customer IDs to attach (1..=1000). All must exist in the caller's business.
        sig { returns(T::Array[String]) }
        attr_accessor :customer_ids

        sig do
          params(
            discount_id: String,
            customer_ids: T::Array[String],
            request_options: Dodopayments::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          discount_id:,
          # Customer IDs to attach (1..=1000). All must exist in the caller's business.
          customer_ids:,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              discount_id: String,
              customer_ids: T::Array[String],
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

# typed: strong

module Dodopayments
  module Models
    module Discounts
      class CustomerListParams < Dodopayments::Internal::Type::BaseModel
        extend Dodopayments::Internal::Type::RequestParameters::Converter
        include Dodopayments::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::Discounts::CustomerListParams,
              Dodopayments::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :discount_id

        # Page number (default = 0).
        sig { returns(T.nilable(Integer)) }
        attr_reader :page_number

        sig { params(page_number: Integer).void }
        attr_writer :page_number

        # Page size (default = 10, max = 100).
        sig { returns(T.nilable(Integer)) }
        attr_reader :page_size

        sig { params(page_size: Integer).void }
        attr_writer :page_size

        sig do
          params(
            discount_id: String,
            page_number: Integer,
            page_size: Integer,
            request_options: Dodopayments::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          discount_id:,
          # Page number (default = 0).
          page_number: nil,
          # Page size (default = 10, max = 100).
          page_size: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              discount_id: String,
              page_number: Integer,
              page_size: Integer,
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

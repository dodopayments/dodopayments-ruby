# typed: strong

module Dodopayments
  module Models
    module Entitlements
      class GrantListAllParams < Dodopayments::Internal::Type::BaseModel
        extend Dodopayments::Internal::Type::RequestParameters::Converter
        include Dodopayments::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::Entitlements::GrantListAllParams,
              Dodopayments::Internal::AnyHash
            )
          end

        # Filter by the ID of the license key on the platform that you used before Dodo.
        # The ID is unique in your business, thus the list has zero or one grant.
        sig { returns(T.nilable(String)) }
        attr_reader :external_license_id

        sig { params(external_license_id: String).void }
        attr_writer :external_license_id

        # Page number (default 0)
        sig { returns(T.nilable(Integer)) }
        attr_reader :page_number

        sig { params(page_number: Integer).void }
        attr_writer :page_number

        # Page size (default 10, max 100)
        sig { returns(T.nilable(Integer)) }
        attr_reader :page_size

        sig { params(page_size: Integer).void }
        attr_writer :page_size

        sig do
          params(
            external_license_id: String,
            page_number: Integer,
            page_size: Integer,
            request_options: Dodopayments::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # Filter by the ID of the license key on the platform that you used before Dodo.
          # The ID is unique in your business, thus the list has zero or one grant.
          external_license_id: nil,
          # Page number (default 0)
          page_number: nil,
          # Page size (default 10, max 100)
          page_size: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              external_license_id: String,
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

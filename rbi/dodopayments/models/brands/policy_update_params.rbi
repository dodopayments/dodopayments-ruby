# typed: strong

module Dodopayments
  module Models
    module Brands
      class PolicyUpdateParams < Dodopayments::Internal::Type::BaseModel
        extend Dodopayments::Internal::Type::RequestParameters::Converter
        include Dodopayments::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::Brands::PolicyUpdateParams,
              Dodopayments::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :id

        # URL of the Terms of Service page. Only http and https URLs are valid.
        sig { returns(String) }
        attr_accessor :terms_of_service

        # URL of the Privacy Policy page. Only http and https URLs are valid. An empty
        # value is no link.
        sig { returns(T.nilable(String)) }
        attr_accessor :privacy_policy

        # URL of the Refund Policy page. Only http and https URLs are valid. An empty
        # value is no link.
        sig { returns(T.nilable(String)) }
        attr_accessor :refund_policy

        sig do
          params(
            id: String,
            terms_of_service: String,
            privacy_policy: T.nilable(String),
            refund_policy: T.nilable(String),
            request_options: Dodopayments::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          id:,
          # URL of the Terms of Service page. Only http and https URLs are valid.
          terms_of_service:,
          # URL of the Privacy Policy page. Only http and https URLs are valid. An empty
          # value is no link.
          privacy_policy: nil,
          # URL of the Refund Policy page. Only http and https URLs are valid. An empty
          # value is no link.
          refund_policy: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              id: String,
              terms_of_service: String,
              privacy_policy: T.nilable(String),
              refund_policy: T.nilable(String),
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

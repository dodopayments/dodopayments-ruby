# typed: strong

module Dodopayments
  module Models
    module Entitlements
      class GrantCreateParams < Dodopayments::Internal::Type::BaseModel
        extend Dodopayments::Internal::Type::RequestParameters::Converter
        include Dodopayments::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::Entitlements::GrantCreateParams,
              Dodopayments::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :id

        # The customer that gets the entitlement.
        sig { returns(String) }
        attr_accessor :customer_id

        # A subscription of the customer whose current product has the entitlement. The
        # grant then follows the subscription: Dodo revokes it on hold and restores it on
        # resume. Omit it for a grant that stays until you revoke it.
        sig { returns(T.nilable(String)) }
        attr_accessor :subscription_id

        sig do
          params(
            id: String,
            customer_id: String,
            subscription_id: T.nilable(String),
            request_options: Dodopayments::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          id:,
          # The customer that gets the entitlement.
          customer_id:,
          # A subscription of the customer whose current product has the entitlement. The
          # grant then follows the subscription: Dodo revokes it on hold and restores it on
          # resume. Omit it for a grant that stays until you revoke it.
          subscription_id: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              id: String,
              customer_id: String,
              subscription_id: T.nilable(String),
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

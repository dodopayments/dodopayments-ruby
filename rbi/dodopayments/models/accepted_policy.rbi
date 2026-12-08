# typed: strong

module Dodopayments
  module Models
    class AcceptedPolicy < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Dodopayments::AcceptedPolicy, Dodopayments::Internal::AnyHash)
        end

      # The brand of the links. The business id is the primary brand.
      sig { returns(String) }
      attr_accessor :brand_id

      sig { returns(String) }
      attr_accessor :terms_of_service

      sig { returns(T.nilable(String)) }
      attr_accessor :privacy_policy

      sig { returns(T.nilable(String)) }
      attr_accessor :refund_policy

      # The policy links of one brand that the customer accepted at checkout.
      sig do
        params(
          brand_id: String,
          terms_of_service: String,
          privacy_policy: T.nilable(String),
          refund_policy: T.nilable(String)
        ).returns(T.attached_class)
      end
      def self.new(
        # The brand of the links. The business id is the primary brand.
        brand_id:,
        terms_of_service:,
        privacy_policy: nil,
        refund_policy: nil
      )
      end

      sig do
        override.returns(
          {
            brand_id: String,
            terms_of_service: String,
            privacy_policy: T.nilable(String),
            refund_policy: T.nilable(String)
          }
        )
      end
      def to_hash
      end
    end
  end
end

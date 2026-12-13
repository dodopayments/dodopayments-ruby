# typed: strong

module Dodopayments
  module Models
    class MeResponse < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Dodopayments::MeResponse, Dodopayments::Internal::AnyHash)
        end

      sig { returns(String) }
      attr_accessor :business_id

      sig { returns(Dodopayments::MeCredential) }
      attr_reader :credential

      sig { params(credential: Dodopayments::MeCredential::OrHash).void }
      attr_writer :credential

      # True when the request is in live mode.
      sig { returns(T::Boolean) }
      attr_accessor :live_mode

      sig { returns(T.nilable(String)) }
      attr_accessor :business_name

      sig do
        params(
          business_id: String,
          credential: Dodopayments::MeCredential::OrHash,
          live_mode: T::Boolean,
          business_name: T.nilable(String)
        ).returns(T.attached_class)
      end
      def self.new(
        business_id:,
        credential:,
        # True when the request is in live mode.
        live_mode:,
        business_name: nil
      )
      end

      sig do
        override.returns(
          {
            business_id: String,
            credential: Dodopayments::MeCredential,
            live_mode: T::Boolean,
            business_name: T.nilable(String)
          }
        )
      end
      def to_hash
      end
    end
  end
end

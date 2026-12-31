# typed: strong

module Dodopayments
  module Models
    class UpsellFunnelCreateParams < Dodopayments::Internal::Type::BaseModel
      extend Dodopayments::Internal::Type::RequestParameters::Converter
      include Dodopayments::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::UpsellFunnelCreateParams,
            Dodopayments::Internal::AnyHash
          )
        end

      # The name that the merchant sees. Customers do not see it.
      sig { returns(String) }
      attr_accessor :name

      sig do
        params(
          name: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # The name that the merchant sees. Customers do not see it.
        name:,
        request_options: {}
      )
      end

      sig do
        override.returns(
          { name: String, request_options: Dodopayments::RequestOptions }
        )
      end
      def to_hash
      end
    end
  end
end

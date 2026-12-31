# typed: strong

module Dodopayments
  module Models
    class UpsellFunnelUpdateParams < Dodopayments::Internal::Type::BaseModel
      extend Dodopayments::Internal::Type::RequestParameters::Converter
      include Dodopayments::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::UpsellFunnelUpdateParams,
            Dodopayments::Internal::AnyHash
          )
        end

      sig { returns(String) }
      attr_accessor :id

      # The name that the merchant sees. Customers do not see it.
      sig { returns(String) }
      attr_accessor :name

      sig do
        params(
          id: String,
          name: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        id:,
        # The name that the merchant sees. Customers do not see it.
        name:,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            id: String,
            name: String,
            request_options: Dodopayments::RequestOptions
          }
        )
      end
      def to_hash
      end
    end
  end
end

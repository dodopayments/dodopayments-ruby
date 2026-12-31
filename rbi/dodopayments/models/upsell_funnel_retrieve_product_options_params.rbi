# typed: strong

module Dodopayments
  module Models
    class UpsellFunnelRetrieveProductOptionsParams < Dodopayments::Internal::Type::BaseModel
      extend Dodopayments::Internal::Type::RequestParameters::Converter
      include Dodopayments::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::UpsellFunnelRetrieveProductOptionsParams,
            Dodopayments::Internal::AnyHash
          )
        end

      # The trigger product of an upgrade offer. The response then has
      # `upgrade_products`.
      sig { returns(T.nilable(String)) }
      attr_reader :upgrade_from

      sig { params(upgrade_from: String).void }
      attr_writer :upgrade_from

      sig do
        params(
          upgrade_from: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # The trigger product of an upgrade offer. The response then has
        # `upgrade_products`.
        upgrade_from: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            upgrade_from: String,
            request_options: Dodopayments::RequestOptions
          }
        )
      end
      def to_hash
      end
    end
  end
end

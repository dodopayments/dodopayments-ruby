# typed: strong

module Dodopayments
  module Models
    class UpsellFunnelTrigger < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::UpsellFunnelTrigger,
            Dodopayments::Internal::AnyHash
          )
        end

      # The ID of the product or of the collection.
      sig { returns(String) }
      attr_accessor :ref_id

      # The kind of item that `ref_id` of a trigger names.
      sig { returns(Dodopayments::UpsellTriggerScope::OrSymbol) }
      attr_accessor :scope

      # A product or a collection that starts the funnel.
      sig do
        params(
          ref_id: String,
          scope: Dodopayments::UpsellTriggerScope::OrSymbol
        ).returns(T.attached_class)
      end
      def self.new(
        # The ID of the product or of the collection.
        ref_id:,
        # The kind of item that `ref_id` of a trigger names.
        scope:
      )
      end

      sig do
        override.returns(
          { ref_id: String, scope: Dodopayments::UpsellTriggerScope::OrSymbol }
        )
      end
      def to_hash
      end
    end
  end
end

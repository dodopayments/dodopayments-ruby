# typed: strong

module Dodopayments
  module Models
    class UpsellTriggerSummary < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::UpsellTriggerSummary,
            Dodopayments::Internal::AnyHash
          )
        end

      sig { returns(String) }
      attr_accessor :ref_id

      # The kind of item that `ref_id` of a trigger names.
      sig { returns(Dodopayments::UpsellTriggerScope::TaggedSymbol) }
      attr_accessor :scope

      # The name of the product or of the collection.
      sig { returns(T.nilable(String)) }
      attr_accessor :name

      sig do
        params(
          ref_id: String,
          scope: Dodopayments::UpsellTriggerScope::OrSymbol,
          name: T.nilable(String)
        ).returns(T.attached_class)
      end
      def self.new(
        ref_id:,
        # The kind of item that `ref_id` of a trigger names.
        scope:,
        # The name of the product or of the collection.
        name: nil
      )
      end

      sig do
        override.returns(
          {
            ref_id: String,
            scope: Dodopayments::UpsellTriggerScope::TaggedSymbol,
            name: T.nilable(String)
          }
        )
      end
      def to_hash
      end
    end
  end
end

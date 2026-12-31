# typed: strong

module Dodopayments
  module Models
    # The kind of item that `ref_id` of a trigger names.
    module UpsellTriggerScope
      extend Dodopayments::Internal::Type::Enum

      TaggedSymbol =
        T.type_alias { T.all(Symbol, Dodopayments::UpsellTriggerScope) }
      OrSymbol = T.type_alias { T.any(Symbol, String) }

      PRODUCT = T.let(:product, Dodopayments::UpsellTriggerScope::TaggedSymbol)
      COLLECTION =
        T.let(:collection, Dodopayments::UpsellTriggerScope::TaggedSymbol)

      sig do
        override.returns(
          T::Array[Dodopayments::UpsellTriggerScope::TaggedSymbol]
        )
      end
      def self.values
      end
    end
  end
end

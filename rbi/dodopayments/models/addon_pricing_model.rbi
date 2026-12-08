# typed: strong

module Dodopayments
  module Models
    # The rule that calculates the line total of an add-on from its quantity.
    module AddonPricingModel
      extend Dodopayments::Internal::Type::Enum

      TaggedSymbol =
        T.type_alias { T.all(Symbol, Dodopayments::AddonPricingModel) }
      OrSymbol = T.type_alias { T.any(Symbol, String) }

      FLAT = T.let(:flat, Dodopayments::AddonPricingModel::TaggedSymbol)
      VOLUME = T.let(:volume, Dodopayments::AddonPricingModel::TaggedSymbol)
      GRADUATED =
        T.let(:graduated, Dodopayments::AddonPricingModel::TaggedSymbol)

      sig do
        override.returns(
          T::Array[Dodopayments::AddonPricingModel::TaggedSymbol]
        )
      end
      def self.values
      end
    end
  end
end

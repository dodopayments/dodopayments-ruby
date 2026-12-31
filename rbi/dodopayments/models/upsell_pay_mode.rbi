# typed: strong

module Dodopayments
  module Models
    # How the customer pays for an offer.
    module UpsellPayMode
      extend Dodopayments::Internal::Type::Enum

      TaggedSymbol = T.type_alias { T.all(Symbol, Dodopayments::UpsellPayMode) }
      OrSymbol = T.type_alias { T.any(Symbol, String) }

      ONE_CLICK = T.let(:one_click, Dodopayments::UpsellPayMode::TaggedSymbol)
      WALLET = T.let(:wallet, Dodopayments::UpsellPayMode::TaggedSymbol)
      FORM = T.let(:form, Dodopayments::UpsellPayMode::TaggedSymbol)

      sig do
        override.returns(T::Array[Dodopayments::UpsellPayMode::TaggedSymbol])
      end
      def self.values
      end
    end
  end
end

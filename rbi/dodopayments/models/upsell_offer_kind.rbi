# typed: strong

module Dodopayments
  module Models
    # `purchase` sells one more product. `upgrade` replaces the subscription of the
    # first payment.
    module UpsellOfferKind
      extend Dodopayments::Internal::Type::Enum

      TaggedSymbol =
        T.type_alias { T.all(Symbol, Dodopayments::UpsellOfferKind) }
      OrSymbol = T.type_alias { T.any(Symbol, String) }

      PURCHASE = T.let(:purchase, Dodopayments::UpsellOfferKind::TaggedSymbol)
      UPGRADE = T.let(:upgrade, Dodopayments::UpsellOfferKind::TaggedSymbol)

      sig do
        override.returns(T::Array[Dodopayments::UpsellOfferKind::TaggedSymbol])
      end
      def self.values
      end
    end
  end
end

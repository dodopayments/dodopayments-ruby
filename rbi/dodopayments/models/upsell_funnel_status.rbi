# typed: strong

module Dodopayments
  module Models
    # The status of an upsell funnel. Only a live funnel shows offers.
    module UpsellFunnelStatus
      extend Dodopayments::Internal::Type::Enum

      TaggedSymbol =
        T.type_alias { T.all(Symbol, Dodopayments::UpsellFunnelStatus) }
      OrSymbol = T.type_alias { T.any(Symbol, String) }

      DRAFT = T.let(:draft, Dodopayments::UpsellFunnelStatus::TaggedSymbol)
      LIVE = T.let(:live, Dodopayments::UpsellFunnelStatus::TaggedSymbol)
      ARCHIVED =
        T.let(:archived, Dodopayments::UpsellFunnelStatus::TaggedSymbol)

      sig do
        override.returns(
          T::Array[Dodopayments::UpsellFunnelStatus::TaggedSymbol]
        )
      end
      def self.values
      end
    end
  end
end

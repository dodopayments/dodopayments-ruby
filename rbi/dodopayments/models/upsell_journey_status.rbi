# typed: strong

module Dodopayments
  module Models
    # The state of an upsell journey.
    module UpsellJourneyStatus
      extend Dodopayments::Internal::Type::Enum

      TaggedSymbol =
        T.type_alias { T.all(Symbol, Dodopayments::UpsellJourneyStatus) }
      OrSymbol = T.type_alias { T.any(Symbol, String) }

      ACTIVE = T.let(:active, Dodopayments::UpsellJourneyStatus::TaggedSymbol)
      COMPLETED =
        T.let(:completed, Dodopayments::UpsellJourneyStatus::TaggedSymbol)
      EXPIRED = T.let(:expired, Dodopayments::UpsellJourneyStatus::TaggedSymbol)

      sig do
        override.returns(
          T::Array[Dodopayments::UpsellJourneyStatus::TaggedSymbol]
        )
      end
      def self.values
      end
    end
  end
end

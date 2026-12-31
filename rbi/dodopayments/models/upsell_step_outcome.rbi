# typed: strong

module Dodopayments
  module Models
    # The state of one offer in a journey.
    module UpsellStepOutcome
      extend Dodopayments::Internal::Type::Enum

      TaggedSymbol =
        T.type_alias { T.all(Symbol, Dodopayments::UpsellStepOutcome) }
      OrSymbol = T.type_alias { T.any(Symbol, String) }

      SHOWN = T.let(:shown, Dodopayments::UpsellStepOutcome::TaggedSymbol)
      SKIPPED = T.let(:skipped, Dodopayments::UpsellStepOutcome::TaggedSymbol)
      PAYING = T.let(:paying, Dodopayments::UpsellStepOutcome::TaggedSymbol)
      PROCESSING =
        T.let(:processing, Dodopayments::UpsellStepOutcome::TaggedSymbol)
      ACCEPTED = T.let(:accepted, Dodopayments::UpsellStepOutcome::TaggedSymbol)
      DECLINED = T.let(:declined, Dodopayments::UpsellStepOutcome::TaggedSymbol)
      TIMED_OUT =
        T.let(:timed_out, Dodopayments::UpsellStepOutcome::TaggedSymbol)
      FAILED = T.let(:failed, Dodopayments::UpsellStepOutcome::TaggedSymbol)

      sig do
        override.returns(
          T::Array[Dodopayments::UpsellStepOutcome::TaggedSymbol]
        )
      end
      def self.values
      end
    end
  end
end

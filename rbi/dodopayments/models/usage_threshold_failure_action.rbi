# typed: strong

module Dodopayments
  module Models
    # The subscription status after a failed threshold payment. Both values use the
    # current retries and dunning.
    module UsageThresholdFailureAction
      extend Dodopayments::Internal::Type::Enum

      TaggedSymbol =
        T.type_alias do
          T.all(Symbol, Dodopayments::UsageThresholdFailureAction)
        end
      OrSymbol = T.type_alias { T.any(Symbol, String) }

      HOLD =
        T.let(:hold, Dodopayments::UsageThresholdFailureAction::TaggedSymbol)
      CONTINUE =
        T.let(
          :continue,
          Dodopayments::UsageThresholdFailureAction::TaggedSymbol
        )

      sig do
        override.returns(
          T::Array[Dodopayments::UsageThresholdFailureAction::TaggedSymbol]
        )
      end
      def self.values
      end
    end
  end
end

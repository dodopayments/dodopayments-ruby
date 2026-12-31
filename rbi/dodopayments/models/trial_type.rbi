# typed: strong

module Dodopayments
  module Models
    # The type of a trial: no trial, a free trial or a paid trial.
    module TrialType
      extend Dodopayments::Internal::Type::Enum

      TaggedSymbol = T.type_alias { T.all(Symbol, Dodopayments::TrialType) }
      OrSymbol = T.type_alias { T.any(Symbol, String) }

      NONE = T.let(:none, Dodopayments::TrialType::TaggedSymbol)
      FREE = T.let(:free, Dodopayments::TrialType::TaggedSymbol)
      PAID = T.let(:paid, Dodopayments::TrialType::TaggedSymbol)

      sig { override.returns(T::Array[Dodopayments::TrialType::TaggedSymbol]) }
      def self.values
      end
    end
  end
end

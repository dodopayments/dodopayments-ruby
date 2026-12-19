# typed: strong

module Dodopayments
  module Models
    # When an add-on bills while its subscription is in a trial. Outside a trial, both
    # settings bill as a normal add-on.
    module AddonTrialBilling
      extend Dodopayments::Internal::Type::Enum

      TaggedSymbol =
        T.type_alias { T.all(Symbol, Dodopayments::AddonTrialBilling) }
      OrSymbol = T.type_alias { T.any(Symbol, String) }

      AT_TRIAL_END =
        T.let(:at_trial_end, Dodopayments::AddonTrialBilling::TaggedSymbol)
      UPFRONT = T.let(:upfront, Dodopayments::AddonTrialBilling::TaggedSymbol)

      sig do
        override.returns(
          T::Array[Dodopayments::AddonTrialBilling::TaggedSymbol]
        )
      end
      def self.values
      end
    end
  end
end

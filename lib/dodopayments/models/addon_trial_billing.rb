# frozen_string_literal: true

module Dodopayments
  module Models
    # When an add-on bills while its subscription is in a trial. Outside a trial, both
    # settings bill as a normal add-on.
    module AddonTrialBilling
      extend Dodopayments::Internal::Type::Enum

      AT_TRIAL_END = :at_trial_end
      UPFRONT = :upfront

      # @!method self.values
      #   @return [Array<Symbol>]
    end
  end
end

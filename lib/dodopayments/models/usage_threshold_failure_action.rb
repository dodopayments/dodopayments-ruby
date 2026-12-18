# frozen_string_literal: true

module Dodopayments
  module Models
    # The subscription status after a failed threshold payment. Both values use the
    # current retries and dunning.
    module UsageThresholdFailureAction
      extend Dodopayments::Internal::Type::Enum

      HOLD = :hold
      CONTINUE = :continue

      # @!method self.values
      #   @return [Array<Symbol>]
    end
  end
end

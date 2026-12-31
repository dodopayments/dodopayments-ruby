# frozen_string_literal: true

module Dodopayments
  module Models
    # The state of one offer in a journey.
    module UpsellStepOutcome
      extend Dodopayments::Internal::Type::Enum

      SHOWN = :shown
      SKIPPED = :skipped
      PAYING = :paying
      PROCESSING = :processing
      ACCEPTED = :accepted
      DECLINED = :declined
      TIMED_OUT = :timed_out
      FAILED = :failed

      # @!method self.values
      #   @return [Array<Symbol>]
    end
  end
end

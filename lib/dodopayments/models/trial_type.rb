# frozen_string_literal: true

module Dodopayments
  module Models
    # The type of a trial: no trial, a free trial or a paid trial.
    module TrialType
      extend Dodopayments::Internal::Type::Enum

      NONE = :none
      FREE = :free
      PAID = :paid

      # @!method self.values
      #   @return [Array<Symbol>]
    end
  end
end

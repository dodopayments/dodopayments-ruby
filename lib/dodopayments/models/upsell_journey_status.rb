# frozen_string_literal: true

module Dodopayments
  module Models
    # The state of an upsell journey.
    module UpsellJourneyStatus
      extend Dodopayments::Internal::Type::Enum

      ACTIVE = :active
      COMPLETED = :completed
      EXPIRED = :expired

      # @!method self.values
      #   @return [Array<Symbol>]
    end
  end
end

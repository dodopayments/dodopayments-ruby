# frozen_string_literal: true

module Dodopayments
  module Models
    # The rule that calculates the line total of an add-on from its quantity.
    module AddonPricingModel
      extend Dodopayments::Internal::Type::Enum

      FLAT = :flat
      VOLUME = :volume
      GRADUATED = :graduated

      # @!method self.values
      #   @return [Array<Symbol>]
    end
  end
end

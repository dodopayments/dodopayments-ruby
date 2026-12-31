# frozen_string_literal: true

module Dodopayments
  module Models
    # The kind of item that `ref_id` of a trigger names.
    module UpsellTriggerScope
      extend Dodopayments::Internal::Type::Enum

      PRODUCT = :product
      COLLECTION = :collection

      # @!method self.values
      #   @return [Array<Symbol>]
    end
  end
end

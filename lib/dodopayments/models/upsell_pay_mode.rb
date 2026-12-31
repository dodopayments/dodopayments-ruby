# frozen_string_literal: true

module Dodopayments
  module Models
    # How the customer pays for an offer.
    module UpsellPayMode
      extend Dodopayments::Internal::Type::Enum

      ONE_CLICK = :one_click
      WALLET = :wallet
      FORM = :form

      # @!method self.values
      #   @return [Array<Symbol>]
    end
  end
end

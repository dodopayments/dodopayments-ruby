# frozen_string_literal: true

module Dodopayments
  module Models
    # `purchase` sells one more product. `upgrade` replaces the subscription of the
    # first payment.
    module UpsellOfferKind
      extend Dodopayments::Internal::Type::Enum

      PURCHASE = :purchase
      UPGRADE = :upgrade

      # @!method self.values
      #   @return [Array<Symbol>]
    end
  end
end

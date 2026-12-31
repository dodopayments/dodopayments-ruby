# frozen_string_literal: true

module Dodopayments
  module Models
    # The status of an upsell funnel. Only a live funnel shows offers.
    module UpsellFunnelStatus
      extend Dodopayments::Internal::Type::Enum

      DRAFT = :draft
      LIVE = :live
      ARCHIVED = :archived

      # @!method self.values
      #   @return [Array<Symbol>]
    end
  end
end

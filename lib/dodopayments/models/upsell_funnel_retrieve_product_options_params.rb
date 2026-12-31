# frozen_string_literal: true

module Dodopayments
  module Models
    # @see Dodopayments::Resources::UpsellFunnels#retrieve_product_options
    class UpsellFunnelRetrieveProductOptionsParams < Dodopayments::Internal::Type::BaseModel
      extend Dodopayments::Internal::Type::RequestParameters::Converter
      include Dodopayments::Internal::Type::RequestParameters

      # @!attribute upgrade_from
      #   The trigger product of an upgrade offer. The response then has
      #   `upgrade_products`.
      #
      #   @return [String, nil]
      optional :upgrade_from, String

      # @!method initialize(upgrade_from: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::UpsellFunnelRetrieveProductOptionsParams} for more
      #   details.
      #
      #   @param upgrade_from [String] The trigger product of an upgrade offer. The response then has `upgrade_products
      #
      #   @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end

# frozen_string_literal: true

module Dodopayments
  module Models
    # @see Dodopayments::Resources::UpsellFunnels#create
    class UpsellFunnelCreateParams < Dodopayments::Internal::Type::BaseModel
      extend Dodopayments::Internal::Type::RequestParameters::Converter
      include Dodopayments::Internal::Type::RequestParameters

      # @!attribute name
      #   The name that the merchant sees. Customers do not see it.
      #
      #   @return [String]
      required :name, String

      # @!method initialize(name:, request_options: {})
      #   @param name [String] The name that the merchant sees. Customers do not see it.
      #
      #   @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end

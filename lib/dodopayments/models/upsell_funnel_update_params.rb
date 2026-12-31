# frozen_string_literal: true

module Dodopayments
  module Models
    # @see Dodopayments::Resources::UpsellFunnels#update
    class UpsellFunnelUpdateParams < Dodopayments::Internal::Type::BaseModel
      extend Dodopayments::Internal::Type::RequestParameters::Converter
      include Dodopayments::Internal::Type::RequestParameters

      # @!attribute id
      #
      #   @return [String]
      required :id, String

      # @!attribute name
      #   The name that the merchant sees. Customers do not see it.
      #
      #   @return [String]
      required :name, String

      # @!method initialize(id:, name:, request_options: {})
      #   @param id [String]
      #
      #   @param name [String] The name that the merchant sees. Customers do not see it.
      #
      #   @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end

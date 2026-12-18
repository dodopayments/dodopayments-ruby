# frozen_string_literal: true

module Dodopayments
  module Models
    # @see Dodopayments::Resources::Brands#archive
    class BrandArchiveParams < Dodopayments::Internal::Type::BaseModel
      extend Dodopayments::Internal::Type::RequestParameters::Converter
      include Dodopayments::Internal::Type::RequestParameters

      # @!attribute id
      #
      #   @return [String]
      required :id, String

      # @!attribute move_products_to
      #   The brand that gets the products, the live subscriptions, the product
      #   collections and the active website domains of the brand that you archive. It
      #   must be a brand of the same business, and it must not be archived. The primary
      #   brand (its brand id is the business id) is a valid target. Omit this field only
      #   when the brand has none of these records.
      #
      #   @return [String, nil]
      optional :move_products_to, String, nil?: true

      # @!method initialize(id:, move_products_to: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::BrandArchiveParams} for more details.
      #
      #   @param id [String]
      #
      #   @param move_products_to [String, nil] The brand that gets the products, the live subscriptions, the product
      #
      #   @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end

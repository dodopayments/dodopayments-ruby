# frozen_string_literal: true

module Dodopayments
  module Models
    module Products
      # @see Dodopayments::Resources::Products::Translations#list
      class ProductTranslationsListResponse < Dodopayments::Internal::Type::BaseModel
        # @!attribute items
        #
        #   @return [Array<Dodopayments::Models::Products::ProductTranslation>]
        required :items, -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::Products::ProductTranslation] }

        # @!method initialize(items:)
        #   The translations of a product.
        #
        #   @param items [Array<Dodopayments::Models::Products::ProductTranslation>]
      end
    end

    ProductTranslationsListResponse = Products::ProductTranslationsListResponse
  end
end

# frozen_string_literal: true

module Dodopayments
  module Models
    class UpsellLiveProduct < Dodopayments::Internal::Type::BaseModel
      # @!attribute funnel_id
      #
      #   @return [String]
      required :funnel_id, String

      # @!attribute funnel_name
      #
      #   @return [String]
      required :funnel_name, String

      # @!attribute product_id
      #
      #   @return [String]
      required :product_id, String

      # @!attribute collection_id
      #   The trigger collection, when the funnel holds the product through a collection.
      #
      #   @return [String, nil]
      optional :collection_id, String, nil?: true

      # @!method initialize(funnel_id:, funnel_name:, product_id:, collection_id: nil)
      #   @param funnel_id [String]
      #
      #   @param funnel_name [String]
      #
      #   @param product_id [String]
      #
      #   @param collection_id [String, nil] The trigger collection, when the funnel holds the product through a collection.
    end
  end
end

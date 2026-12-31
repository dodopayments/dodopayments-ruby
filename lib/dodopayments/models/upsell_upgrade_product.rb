# frozen_string_literal: true

module Dodopayments
  module Models
    class UpsellUpgradeProduct < Dodopayments::Internal::Type::BaseModel
      # @!attribute product_id
      #
      #   @return [String]
      required :product_id, String

      # @!attribute name
      #
      #   @return [String, nil]
      optional :name, String, nil?: true

      # @!method initialize(product_id:, name: nil)
      #   @param product_id [String]
      #   @param name [String, nil]
    end
  end
end

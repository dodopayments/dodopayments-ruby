# frozen_string_literal: true

module Dodopayments
  module Models
    class UpsellFunnelTrigger < Dodopayments::Internal::Type::BaseModel
      # @!attribute ref_id
      #   The ID of the product or of the collection.
      #
      #   @return [String]
      required :ref_id, String

      # @!attribute scope
      #   The kind of item that `ref_id` of a trigger names.
      #
      #   @return [Symbol, Dodopayments::Models::UpsellTriggerScope]
      required :scope, enum: -> { Dodopayments::UpsellTriggerScope }

      # @!method initialize(ref_id:, scope:)
      #   A product or a collection that starts the funnel.
      #
      #   @param ref_id [String] The ID of the product or of the collection.
      #
      #   @param scope [Symbol, Dodopayments::Models::UpsellTriggerScope] The kind of item that `ref_id` of a trigger names.
    end
  end
end

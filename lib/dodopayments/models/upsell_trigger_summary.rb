# frozen_string_literal: true

module Dodopayments
  module Models
    class UpsellTriggerSummary < Dodopayments::Internal::Type::BaseModel
      # @!attribute ref_id
      #
      #   @return [String]
      required :ref_id, String

      # @!attribute scope
      #   The kind of item that `ref_id` of a trigger names.
      #
      #   @return [Symbol, Dodopayments::Models::UpsellTriggerScope]
      required :scope, enum: -> { Dodopayments::UpsellTriggerScope }

      # @!attribute name
      #   The name of the product or of the collection.
      #
      #   @return [String, nil]
      optional :name, String, nil?: true

      # @!method initialize(ref_id:, scope:, name: nil)
      #   @param ref_id [String]
      #
      #   @param scope [Symbol, Dodopayments::Models::UpsellTriggerScope] The kind of item that `ref_id` of a trigger names.
      #
      #   @param name [String, nil] The name of the product or of the collection.
    end
  end
end

# frozen_string_literal: true

module Dodopayments
  module Models
    class TranslationsListResponse < Dodopayments::Internal::Type::BaseModel
      # @!attribute items
      #
      #   @return [Array<Dodopayments::Models::Translation>]
      required :items, -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::Translation] }

      # @!method initialize(items:)
      #   The translations of an add-on, a product collection or a meter.
      #
      #   @param items [Array<Dodopayments::Models::Translation>]
    end
  end
end

# frozen_string_literal: true

module Dodopayments
  module Models
    module Discounts
      # @see Dodopayments::Resources::Discounts::Customers#attach
      class CustomerAttachResponse < Dodopayments::Internal::Type::BaseModel
        # @!attribute items
        #
        #   @return [Array<Dodopayments::Models::Discounts::DiscountCustomer>]
        required :items, -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::Discounts::DiscountCustomer] }

        # @!method initialize(items:)
        #   @param items [Array<Dodopayments::Models::Discounts::DiscountCustomer>]
      end
    end
  end
end

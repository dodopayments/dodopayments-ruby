# frozen_string_literal: true

module Dodopayments
  module Models
    module Discounts
      # @see Dodopayments::Resources::Discounts::Customers#list
      class DiscountCustomer < Dodopayments::Internal::Type::BaseModel
        # @!attribute customer_id
        #
        #   @return [String]
        required :customer_id, String

        # @!method initialize(customer_id:)
        #   @param customer_id [String]
      end
    end

    DiscountCustomer = Discounts::DiscountCustomer
  end
end

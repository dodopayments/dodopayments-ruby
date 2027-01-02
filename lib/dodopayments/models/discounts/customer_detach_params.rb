# frozen_string_literal: true

module Dodopayments
  module Models
    module Discounts
      # @see Dodopayments::Resources::Discounts::Customers#detach
      class CustomerDetachParams < Dodopayments::Internal::Type::BaseModel
        extend Dodopayments::Internal::Type::RequestParameters::Converter
        include Dodopayments::Internal::Type::RequestParameters

        # @!attribute discount_id
        #
        #   @return [String]
        required :discount_id, String

        # @!attribute customer_id
        #
        #   @return [String]
        required :customer_id, String

        # @!method initialize(discount_id:, customer_id:, request_options: {})
        #   @param discount_id [String]
        #   @param customer_id [String]
        #   @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end

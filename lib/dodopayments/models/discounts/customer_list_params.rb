# frozen_string_literal: true

module Dodopayments
  module Models
    module Discounts
      # @see Dodopayments::Resources::Discounts::Customers#list
      class CustomerListParams < Dodopayments::Internal::Type::BaseModel
        extend Dodopayments::Internal::Type::RequestParameters::Converter
        include Dodopayments::Internal::Type::RequestParameters

        # @!attribute discount_id
        #
        #   @return [String]
        required :discount_id, String

        # @!attribute page_number
        #   Page number (default = 0).
        #
        #   @return [Integer, nil]
        optional :page_number, Integer

        # @!attribute page_size
        #   Page size (default = 10, max = 100).
        #
        #   @return [Integer, nil]
        optional :page_size, Integer

        # @!method initialize(discount_id:, page_number: nil, page_size: nil, request_options: {})
        #   @param discount_id [String]
        #
        #   @param page_number [Integer] Page number (default = 0).
        #
        #   @param page_size [Integer] Page size (default = 10, max = 100).
        #
        #   @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end

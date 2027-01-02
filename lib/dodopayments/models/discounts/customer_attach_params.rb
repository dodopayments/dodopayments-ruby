# frozen_string_literal: true

module Dodopayments
  module Models
    module Discounts
      # @see Dodopayments::Resources::Discounts::Customers#attach
      class CustomerAttachParams < Dodopayments::Internal::Type::BaseModel
        extend Dodopayments::Internal::Type::RequestParameters::Converter
        include Dodopayments::Internal::Type::RequestParameters

        # @!attribute discount_id
        #
        #   @return [String]
        required :discount_id, String

        # @!attribute customer_ids
        #   Customer IDs to attach (1..=1000). All must exist in the caller's business.
        #
        #   @return [Array<String>]
        required :customer_ids, Dodopayments::Internal::Type::ArrayOf[String]

        # @!method initialize(discount_id:, customer_ids:, request_options: {})
        #   @param discount_id [String]
        #
        #   @param customer_ids [Array<String>] Customer IDs to attach (1..=1000). All must exist in the caller's business.
        #
        #   @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end

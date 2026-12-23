# frozen_string_literal: true

module Dodopayments
  module Models
    # @see Dodopayments::Resources::Discounts#retrieve_reservations
    class DiscountRetrieveReservationsParams < Dodopayments::Internal::Type::BaseModel
      extend Dodopayments::Internal::Type::RequestParameters::Converter
      include Dodopayments::Internal::Type::RequestParameters

      # @!attribute discount_id
      #
      #   @return [String]
      required :discount_id, String

      # @!method initialize(discount_id:, request_options: {})
      #   @param discount_id [String]
      #   @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end

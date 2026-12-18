# frozen_string_literal: true

module Dodopayments
  module Models
    module Entitlements
      # @see Dodopayments::Resources::Entitlements::Grants#list_all
      class GrantListAllParams < Dodopayments::Internal::Type::BaseModel
        extend Dodopayments::Internal::Type::RequestParameters::Converter
        include Dodopayments::Internal::Type::RequestParameters

        # @!attribute external_license_id
        #   Filter by the ID of the license key on the platform that you used before Dodo.
        #   The ID is unique in your business, thus the list has zero or one grant.
        #
        #   @return [String, nil]
        optional :external_license_id, String

        # @!attribute page_number
        #   Page number (default 0)
        #
        #   @return [Integer, nil]
        optional :page_number, Integer

        # @!attribute page_size
        #   Page size (default 10, max 100)
        #
        #   @return [Integer, nil]
        optional :page_size, Integer

        # @!method initialize(external_license_id: nil, page_number: nil, page_size: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Dodopayments::Models::Entitlements::GrantListAllParams} for more details.
        #
        #   @param external_license_id [String] Filter by the ID of the license key on the platform that you used before Dodo. T
        #
        #   @param page_number [Integer] Page number (default 0)
        #
        #   @param page_size [Integer] Page size (default 10, max 100)
        #
        #   @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end

# frozen_string_literal: true

module Dodopayments
  module Models
    # @see Dodopayments::Resources::UpsellFunnels#list
    class UpsellFunnelListParams < Dodopayments::Internal::Type::BaseModel
      extend Dodopayments::Internal::Type::RequestParameters::Converter
      include Dodopayments::Internal::Type::RequestParameters

      # @!attribute page_number
      #   The default is 0, the first page.
      #
      #   @return [Integer, nil]
      optional :page_number, Integer

      # @!attribute page_size
      #   1 to 100. The default is 10.
      #
      #   @return [Integer, nil]
      optional :page_size, Integer

      # @!attribute status
      #   With no status, the list has the funnels of each status.
      #
      #   @return [Symbol, Dodopayments::Models::UpsellFunnelStatus, nil]
      optional :status, enum: -> { Dodopayments::UpsellFunnelStatus }

      # @!method initialize(page_number: nil, page_size: nil, status: nil, request_options: {})
      #   @param page_number [Integer] The default is 0, the first page.
      #
      #   @param page_size [Integer] 1 to 100. The default is 10.
      #
      #   @param status [Symbol, Dodopayments::Models::UpsellFunnelStatus] With no status, the list has the funnels of each status.
      #
      #   @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end

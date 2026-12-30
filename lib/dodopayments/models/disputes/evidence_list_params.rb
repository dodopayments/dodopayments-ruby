# frozen_string_literal: true

module Dodopayments
  module Models
    module Disputes
      # @see Dodopayments::Resources::Disputes::Evidences#list
      class EvidenceListParams < Dodopayments::Internal::Type::BaseModel
        extend Dodopayments::Internal::Type::RequestParameters::Converter
        include Dodopayments::Internal::Type::RequestParameters

        # @!attribute dispute_id
        #
        #   @return [String]
        required :dispute_id, String

        # @!attribute page_number
        #   Page number default is 0
        #
        #   @return [Integer, nil]
        optional :page_number, Integer

        # @!attribute page_size
        #   Page size default is 10 max is 100
        #
        #   @return [Integer, nil]
        optional :page_size, Integer

        # @!method initialize(dispute_id:, page_number: nil, page_size: nil, request_options: {})
        #   @param dispute_id [String]
        #
        #   @param page_number [Integer] Page number default is 0
        #
        #   @param page_size [Integer] Page size default is 10 max is 100
        #
        #   @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end

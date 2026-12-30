# frozen_string_literal: true

module Dodopayments
  module Models
    module Disputes
      # @see Dodopayments::Resources::Disputes::EvidenceFiles#create
      class EvidenceFileCreateParams < Dodopayments::Internal::Type::BaseModel
        extend Dodopayments::Internal::Type::RequestParameters::Converter
        include Dodopayments::Internal::Type::RequestParameters

        # @!attribute dispute_id
        #
        #   @return [String]
        required :dispute_id, String

        # @!method initialize(dispute_id:, request_options: {})
        #   @param dispute_id [String]
        #   @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end

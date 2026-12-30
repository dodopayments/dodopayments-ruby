# frozen_string_literal: true

module Dodopayments
  module Models
    module Disputes
      # @see Dodopayments::Resources::Disputes::Evidences#retrieve
      class EvidenceRetrieveParams < Dodopayments::Internal::Type::BaseModel
        extend Dodopayments::Internal::Type::RequestParameters::Converter
        include Dodopayments::Internal::Type::RequestParameters

        # @!attribute dispute_id
        #
        #   @return [String]
        required :dispute_id, String

        # @!attribute evidence_id
        #
        #   @return [String]
        required :evidence_id, String

        # @!method initialize(dispute_id:, evidence_id:, request_options: {})
        #   @param dispute_id [String]
        #   @param evidence_id [String]
        #   @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end

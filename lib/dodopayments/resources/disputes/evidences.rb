# frozen_string_literal: true

module Dodopayments
  module Resources
    class Disputes
      class Evidences
        # Get one evidence of a dispute.
        #
        # @overload retrieve(evidence_id, dispute_id:, request_options: {})
        #
        # @param evidence_id [String] Evidence ID
        #
        # @param dispute_id [String] Dispute ID
        #
        # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Dodopayments::Models::Disputes::DisputeEvidence]
        #
        # @see Dodopayments::Models::Disputes::EvidenceRetrieveParams
        def retrieve(evidence_id, params)
          parsed, options = Dodopayments::Disputes::EvidenceRetrieveParams.dump_request(params)
          dispute_id =
            parsed.delete(:dispute_id) do
              raise ArgumentError.new("missing required path argument #{_1}")
            end
          @client.request(
            method: :get,
            path: ["disputes/%1$s/evidences/%2$s", dispute_id, evidence_id],
            model: Dodopayments::Disputes::DisputeEvidence,
            options: options
          )
        end

        # List the evidences of a dispute, newest first.
        #
        # @overload list(dispute_id, page_number: nil, page_size: nil, request_options: {})
        #
        # @param dispute_id [String] Dispute ID
        #
        # @param page_number [Integer] Page number default is 0
        #
        # @param page_size [Integer] Page size default is 10 max is 100
        #
        # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Dodopayments::Internal::DefaultPageNumberPagination<Dodopayments::Models::Disputes::DisputeEvidence>]
        #
        # @see Dodopayments::Models::Disputes::EvidenceListParams
        def list(dispute_id, params = {})
          parsed, options = Dodopayments::Disputes::EvidenceListParams.dump_request(params)
          query = Dodopayments::Internal::Util.encode_query_params(parsed)
          @client.request(
            method: :get,
            path: ["disputes/%1$s/evidences", dispute_id],
            query: query,
            page: Dodopayments::Internal::DefaultPageNumberPagination,
            model: Dodopayments::Disputes::DisputeEvidence,
            options: options
          )
        end

        # @api private
        #
        # @param client [Dodopayments::Client]
        def initialize(client:)
          @client = client
        end
      end
    end
  end
end

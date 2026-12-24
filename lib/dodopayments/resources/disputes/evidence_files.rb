# frozen_string_literal: true

module Dodopayments
  module Resources
    class Disputes
      class EvidenceFiles
        # Create an upload URL for one evidence file of the dispute. Upload the file to
        # this URL. Then send its `file_id` in the challenge request.
        #
        # @overload create(dispute_id, request_options: {})
        #
        # @param dispute_id [String] Dispute ID
        #
        # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Dodopayments::Models::Disputes::EvidenceFileUpload]
        #
        # @see Dodopayments::Models::Disputes::EvidenceFileCreateParams
        def create(dispute_id, params = {})
          @client.request(
            method: :post,
            path: ["disputes/%1$s/evidence-files", dispute_id],
            model: Dodopayments::Disputes::EvidenceFileUpload,
            options: params[:request_options]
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

# frozen_string_literal: true

module Dodopayments
  module Resources
    class Disputes
      # @return [Dodopayments::Resources::Disputes::Evidences]
      attr_reader :evidences

      # @return [Dodopayments::Resources::Disputes::EvidenceFiles]
      attr_reader :evidence_files

      # @overload retrieve(dispute_id, request_options: {})
      #
      # @param dispute_id [String] Dispute Id
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::GetDispute]
      #
      # @see Dodopayments::Models::DisputeRetrieveParams
      def retrieve(dispute_id, params = {})
        @client.request(
          method: :get,
          path: ["disputes/%1$s", dispute_id],
          model: Dodopayments::GetDispute,
          options: params[:request_options]
        )
      end

      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::DisputeListParams} for more details.
      #
      # @overload list(amount_gte: nil, amount_lte: nil, billing_country: nil, created_at_gte: nil, created_at_lte: nil, currency: nil, customer_id: nil, dispute_stage: nil, dispute_stages: nil, dispute_status: nil, dispute_statuses: nil, page_number: nil, page_size: nil, sort_by: nil, sort_order: nil, request_options: {})
      #
      # @param amount_gte [Integer] Get the disputes with an `amount` that is equal to or more than this value, in t
      #
      # @param amount_lte [Integer] Get the disputes with an `amount` that is equal to or less than this value, in t
      #
      # @param billing_country [Array<Symbol, Dodopayments::Models::DisputeListParams::BillingCountry>] Filter by the billing country of the disputed payment. Each dispute in the list
      #
      # @param created_at_gte [Time] Get events after this created time
      #
      # @param created_at_lte [Time] Get events created before this time
      #
      # @param currency [Symbol, Dodopayments::Models::DisputeListParams::Currency] Filter by the currency of the disputed amount.
      #
      # @param customer_id [String] Filter by customer_id
      #
      # @param dispute_stage [Symbol, Dodopayments::Models::DisputeListParams::DisputeStage] Filter by dispute stage
      #
      # @param dispute_stages [Array<Symbol, Dodopayments::Models::DisputeStage>] Filter by more than one stage. Each dispute in the list has one of these stages.
      #
      # @param dispute_status [Symbol, Dodopayments::Models::DisputeListParams::DisputeStatus] Filter by dispute status
      #
      # @param dispute_statuses [Array<Symbol, Dodopayments::Models::DisputeStatus>] Filter by more than one status. Each dispute in the list has one of these status
      #
      # @param page_number [Integer] Page number default is 0
      #
      # @param page_size [Integer] Page size default is 10 max is 100
      #
      # @param sort_by [Symbol, Dodopayments::Models::DisputeListParams::SortBy] The column that sets the order. The default is `created_at`. With `respond_by`,
      #
      # @param sort_order [Symbol, Dodopayments::Models::DisputeListParams::SortOrder] The sort direction. The default is `desc`.
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Internal::DefaultPageNumberPagination<Dodopayments::Models::DisputeListResponse>]
      #
      # @see Dodopayments::Models::DisputeListParams
      def list(params = {})
        parsed, options = Dodopayments::DisputeListParams.dump_request(params)
        query = Dodopayments::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "disputes",
          query: query,
          page: Dodopayments::Internal::DefaultPageNumberPagination,
          model: Dodopayments::Models::DisputeListResponse,
          options: options
        )
      end

      # Accept an open dispute.
      #
      # @overload accept(dispute_id, request_options: {})
      #
      # @param dispute_id [String] Dispute ID
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::GetDispute]
      #
      # @see Dodopayments::Models::DisputeAcceptParams
      def accept(dispute_id, params = {})
        @client.request(
          method: :post,
          path: ["disputes/%1$s/accept", dispute_id],
          model: Dodopayments::GetDispute,
          options: params[:request_options]
        )
      end

      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::DisputeChallengeParams} for more details.
      #
      # If the dispute has a draft evidence from the dashboard, the draft becomes the
      # evidence. Each field that you send replaces the draft value. Each field that you
      # do not send keeps the draft value. A `files` list replaces the draft files.
      #
      # @overload challenge(dispute_id, files: nil, product_service_details: nil, product_type: nil, reason_to_win: nil, remarks: nil, request_options: {})
      #
      # @param dispute_id [String] Dispute ID
      #
      # @param files [Array<Dodopayments::Models::Disputes::EvidenceFileInput>, nil] The files of the evidence, a maximum of 10. Each file must be a PDF, JPG, PNG or
      #
      # @param product_service_details [String, nil] Details about the product or the service.
      #
      # @param product_type [String, nil] The type of the product or of the service.
      #
      # @param reason_to_win [String, nil] The reason that the merchant gives to win the dispute.
      #
      # @param remarks [String, nil] Remarks about the evidence.
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::GetDispute]
      #
      # @see Dodopayments::Models::DisputeChallengeParams
      def challenge(dispute_id, params = {})
        parsed, options = Dodopayments::DisputeChallengeParams.dump_request(params)
        @client.request(
          method: :post,
          path: ["disputes/%1$s/challenge", dispute_id],
          body: parsed,
          model: Dodopayments::GetDispute,
          options: options
        )
      end

      # @api private
      #
      # @param client [Dodopayments::Client]
      def initialize(client:)
        @client = client
        @evidences = Dodopayments::Resources::Disputes::Evidences.new(client: client)
        @evidence_files = Dodopayments::Resources::Disputes::EvidenceFiles.new(client: client)
      end
    end
  end
end

# typed: strong

module Dodopayments
  module Resources
    class Disputes
      sig { returns(Dodopayments::Resources::Disputes::Evidences) }
      attr_reader :evidences

      sig { returns(Dodopayments::Resources::Disputes::EvidenceFiles) }
      attr_reader :evidence_files

      sig do
        params(
          dispute_id: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::GetDispute)
      end
      def retrieve(
        # Dispute Id
        dispute_id,
        request_options: {}
      )
      end

      sig do
        params(
          amount_gte: Integer,
          amount_lte: Integer,
          billing_country:
            T::Array[Dodopayments::DisputeListParams::BillingCountry::OrSymbol],
          created_at_gte: Time,
          created_at_lte: Time,
          currency: Dodopayments::DisputeListParams::Currency::OrSymbol,
          customer_id: String,
          dispute_stage:
            Dodopayments::DisputeListParams::DisputeStage::OrSymbol,
          dispute_stages: T::Array[Dodopayments::DisputeStage::OrSymbol],
          dispute_status:
            Dodopayments::DisputeListParams::DisputeStatus::OrSymbol,
          dispute_statuses: T::Array[Dodopayments::DisputeStatus::OrSymbol],
          page_number: Integer,
          page_size: Integer,
          sort_by: Dodopayments::DisputeListParams::SortBy::OrSymbol,
          sort_order: Dodopayments::DisputeListParams::SortOrder::OrSymbol,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(
          Dodopayments::Internal::DefaultPageNumberPagination[
            Dodopayments::Models::DisputeListResponse
          ]
        )
      end
      def list(
        # Get the disputes with an `amount` that is equal to or more than this value, in
        # the smallest unit of the dispute currency.
        amount_gte: nil,
        # Get the disputes with an `amount` that is equal to or less than this value, in
        # the smallest unit of the dispute currency.
        amount_lte: nil,
        # Filter by the billing country of the disputed payment. Each dispute in the list
        # is for a payment with one of these countries.
        billing_country: nil,
        # Get events after this created time
        created_at_gte: nil,
        # Get events created before this time
        created_at_lte: nil,
        # Filter by the currency of the disputed amount.
        currency: nil,
        # Filter by customer_id
        customer_id: nil,
        # Filter by dispute stage
        dispute_stage: nil,
        # Filter by more than one stage. Each dispute in the list has one of these stages.
        # With `dispute_stage`, each dispute must also have that stage.
        dispute_stages: nil,
        # Filter by dispute status
        dispute_status: nil,
        # Filter by more than one status. Each dispute in the list has one of these
        # statuses. With `dispute_status`, each dispute must also have that status.
        dispute_statuses: nil,
        # Page number default is 0
        page_number: nil,
        # Page size default is 10 max is 100
        page_size: nil,
        # The column that sets the order. The default is `created_at`. With `respond_by`,
        # open disputes are first, then the deadline in the direction of `sort_order`. To
        # show the nearest deadline first, send `sort_order=asc`.
        sort_by: nil,
        # The sort direction. The default is `desc`.
        sort_order: nil,
        request_options: {}
      )
      end

      # Accept an open dispute.
      sig do
        params(
          dispute_id: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::GetDispute)
      end
      def accept(
        # Dispute ID
        dispute_id,
        request_options: {}
      )
      end

      # If the dispute has a draft evidence from the dashboard, the draft becomes the
      # evidence. Each field that you send replaces the draft value. Each field that you
      # do not send keeps the draft value. A `files` list replaces the draft files.
      sig do
        params(
          dispute_id: String,
          files:
            T.nilable(
              T::Array[Dodopayments::Disputes::EvidenceFileInput::OrHash]
            ),
          product_service_details: T.nilable(String),
          product_type: T.nilable(String),
          reason_to_win: T.nilable(String),
          remarks: T.nilable(String),
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::GetDispute)
      end
      def challenge(
        # Dispute ID
        dispute_id,
        # The files of the evidence, a maximum of 10. Each file must be a PDF, JPG, PNG or
        # ZIP file of 5 MB or less. Get each `file_id` from
        # `POST /disputes/{dispute_id}/evidence-files`.
        files: nil,
        # Details about the product or the service.
        product_service_details: nil,
        # The type of the product or of the service.
        product_type: nil,
        # The reason that the merchant gives to win the dispute.
        reason_to_win: nil,
        # Remarks about the evidence.
        remarks: nil,
        request_options: {}
      )
      end

      # @api private
      sig { params(client: Dodopayments::Client).returns(T.attached_class) }
      def self.new(client:)
      end
    end
  end
end

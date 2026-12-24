# frozen_string_literal: true

module Dodopayments
  module Models
    module Disputes
      # @see Dodopayments::Resources::Disputes::Evidences#retrieve
      class DisputeEvidence < Dodopayments::Internal::Type::BaseModel
        # @!attribute id
        #   Unique identifier for the evidence record
        #
        #   @return [String]
        required :id, String

        # @!attribute created_at
        #   When the evidence was created
        #
        #   @return [Time]
        required :created_at, Time

        # @!attribute files
        #   The files of the evidence. For an evidence from before the file list, the files
        #   are `evidence_doc_id` and `access_log_id`.
        #
        #   @return [Array<Dodopayments::Models::Disputes::DisputeEvidenceFile>]
        required :files, -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::Disputes::DisputeEvidenceFile] }

        # @!attribute access_log_id
        #   UUID of the access log
        #
        #   @return [String, nil]
        optional :access_log_id, String, nil?: true

        # @!attribute dispute_id
        #   The dispute ID this evidence is associated with
        #
        #   @return [String, nil]
        optional :dispute_id, String, nil?: true

        # @!attribute evidence_doc_id
        #   UUID of the evidence document
        #
        #   @return [String, nil]
        optional :evidence_doc_id, String, nil?: true

        # @!attribute product_service_details
        #   Details about the product or service
        #
        #   @return [String, nil]
        optional :product_service_details, String, nil?: true

        # @!attribute product_type
        #   Product type
        #
        #   @return [String, nil]
        optional :product_type, String, nil?: true

        # @!attribute reason_to_win
        #   Reason why the merchant believes they should win the dispute
        #
        #   @return [String, nil]
        optional :reason_to_win, String, nil?: true

        # @!attribute remarks
        #   Remarks about the evidence
        #
        #   @return [String, nil]
        optional :remarks, String, nil?: true

        # @!method initialize(id:, created_at:, files:, access_log_id: nil, dispute_id: nil, evidence_doc_id: nil, product_service_details: nil, product_type: nil, reason_to_win: nil, remarks: nil)
        #   Some parameter documentations has been truncated, see
        #   {Dodopayments::Models::Disputes::DisputeEvidence} for more details.
        #
        #   @param id [String] Unique identifier for the evidence record
        #
        #   @param created_at [Time] When the evidence was created
        #
        #   @param files [Array<Dodopayments::Models::Disputes::DisputeEvidenceFile>] The files of the evidence. For an evidence from before the file list, the files
        #
        #   @param access_log_id [String, nil] UUID of the access log
        #
        #   @param dispute_id [String, nil] The dispute ID this evidence is associated with
        #
        #   @param evidence_doc_id [String, nil] UUID of the evidence document
        #
        #   @param product_service_details [String, nil] Details about the product or service
        #
        #   @param product_type [String, nil] Product type
        #
        #   @param reason_to_win [String, nil] Reason why the merchant believes they should win the dispute
        #
        #   @param remarks [String, nil] Remarks about the evidence
      end
    end

    DisputeEvidence = Disputes::DisputeEvidence
  end
end

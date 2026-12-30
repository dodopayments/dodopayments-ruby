# frozen_string_literal: true

module Dodopayments
  module Models
    # @see Dodopayments::Resources::Disputes#challenge
    class DisputeChallengeParams < Dodopayments::Internal::Type::BaseModel
      extend Dodopayments::Internal::Type::RequestParameters::Converter
      include Dodopayments::Internal::Type::RequestParameters

      # @!attribute dispute_id
      #
      #   @return [String]
      required :dispute_id, String

      # @!attribute files
      #   The files of the evidence, a maximum of 10. Each file must be a PDF, JPG, PNG or
      #   ZIP file of 5 MB or less. Get each `file_id` from
      #   `POST /disputes/{dispute_id}/evidence-files`.
      #
      #   @return [Array<Dodopayments::Models::Disputes::EvidenceFileInput>, nil]
      optional :files,
               -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::Disputes::EvidenceFileInput] },
               nil?: true

      # @!attribute product_service_details
      #   Details about the product or the service.
      #
      #   @return [String, nil]
      optional :product_service_details, String, nil?: true

      # @!attribute product_type
      #   The type of the product or of the service.
      #
      #   @return [String, nil]
      optional :product_type, String, nil?: true

      # @!attribute reason_to_win
      #   The reason that the merchant gives to win the dispute.
      #
      #   @return [String, nil]
      optional :reason_to_win, String, nil?: true

      # @!attribute remarks
      #   Remarks about the evidence.
      #
      #   @return [String, nil]
      optional :remarks, String, nil?: true

      # @!method initialize(dispute_id:, files: nil, product_service_details: nil, product_type: nil, reason_to_win: nil, remarks: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::DisputeChallengeParams} for more details.
      #
      #   @param dispute_id [String]
      #
      #   @param files [Array<Dodopayments::Models::Disputes::EvidenceFileInput>, nil] The files of the evidence, a maximum of 10. Each file must be a PDF, JPG, PNG or
      #
      #   @param product_service_details [String, nil] Details about the product or the service.
      #
      #   @param product_type [String, nil] The type of the product or of the service.
      #
      #   @param reason_to_win [String, nil] The reason that the merchant gives to win the dispute.
      #
      #   @param remarks [String, nil] Remarks about the evidence.
      #
      #   @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end

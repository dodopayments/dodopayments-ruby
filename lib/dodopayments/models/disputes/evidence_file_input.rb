# frozen_string_literal: true

module Dodopayments
  module Models
    module Disputes
      class EvidenceFileInput < Dodopayments::Internal::Type::BaseModel
        # @!attribute file_id
        #   The ID of the uploaded file, from `POST /disputes/{dispute_id}/evidence-files`
        #   or `POST /dashboard/private-files`.
        #
        #   @return [String]
        required :file_id, String

        # @!attribute file_name
        #   The file name to show, for example `receipt.pdf`.
        #
        #   @return [String]
        required :file_name, String

        # @!attribute evidence_type
        #   The type of the file.
        #
        #   @return [Symbol, Dodopayments::Models::Disputes::EvidenceFileType, nil]
        optional :evidence_type, enum: -> { Dodopayments::Disputes::EvidenceFileType }, nil?: true

        # @!method initialize(file_id:, file_name:, evidence_type: nil)
        #   Some parameter documentations has been truncated, see
        #   {Dodopayments::Models::Disputes::EvidenceFileInput} for more details.
        #
        #   A file of the evidence in the request.
        #
        #   @param file_id [String] The ID of the uploaded file, from `POST /disputes/{dispute_id}/evidence-files` o
        #
        #   @param file_name [String] The file name to show, for example `receipt.pdf`.
        #
        #   @param evidence_type [Symbol, Dodopayments::Models::Disputes::EvidenceFileType, nil] The type of the file.
      end
    end
  end
end

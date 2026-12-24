# frozen_string_literal: true

module Dodopayments
  module Models
    module Disputes
      class DisputeEvidenceFile < Dodopayments::Internal::Type::BaseModel
        # @!attribute file_id
        #   The ID of the file. Only the dashboard can download the file.
        #
        #   @return [String]
        required :file_id, String

        # @!attribute content_type
        #   The content type of the file, for example `application/pdf`. Null for a file of
        #   an evidence from before the file list.
        #
        #   @return [String, nil]
        optional :content_type, String, nil?: true

        # @!attribute evidence_type
        #   The type of the file.
        #
        #   @return [Symbol, Dodopayments::Models::Disputes::EvidenceFileType, nil]
        optional :evidence_type, enum: -> { Dodopayments::Disputes::EvidenceFileType }, nil?: true

        # @!attribute file_name
        #   The file name. Null for a file of an evidence from before the file list.
        #
        #   @return [String, nil]
        optional :file_name, String, nil?: true

        # @!attribute size_bytes
        #   The size of the file in bytes. Null for a file of an evidence from before the
        #   file list.
        #
        #   @return [Integer, nil]
        optional :size_bytes, Integer, nil?: true

        # @!method initialize(file_id:, content_type: nil, evidence_type: nil, file_name: nil, size_bytes: nil)
        #   Some parameter documentations has been truncated, see
        #   {Dodopayments::Models::Disputes::DisputeEvidenceFile} for more details.
        #
        #   A file of the evidence in a response.
        #
        #   @param file_id [String] The ID of the file. Only the dashboard can download the file.
        #
        #   @param content_type [String, nil] The content type of the file, for example `application/pdf`. Null for a file of
        #
        #   @param evidence_type [Symbol, Dodopayments::Models::Disputes::EvidenceFileType, nil] The type of the file.
        #
        #   @param file_name [String, nil] The file name. Null for a file of an evidence from before the file list.
        #
        #   @param size_bytes [Integer, nil] The size of the file in bytes. Null for a file of an evidence from before the fi
      end
    end

    DisputeEvidenceFile = Disputes::DisputeEvidenceFile
  end
end

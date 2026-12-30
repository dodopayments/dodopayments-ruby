# frozen_string_literal: true

module Dodopayments
  module Models
    module Disputes
      # @see Dodopayments::Resources::Disputes::EvidenceFiles#create
      class EvidenceFileUpload < Dodopayments::Internal::Type::BaseModel
        # @!attribute expires_at
        #   The time after which the upload URL is not valid.
        #
        #   @return [Time]
        required :expires_at, Time

        # @!attribute file_id
        #   The ID of the evidence file. Put this ID in `files` of
        #   `POST /disputes/{dispute_id}/challenge`.
        #
        #   @return [String]
        required :file_id, String

        # @!attribute upload_url
        #   Send the file bytes to this URL with an HTTP PUT request before `expires_at`.
        #   The file must be a PDF, JPG, PNG or ZIP file of a maximum of 5 MB.
        #
        #   @return [String]
        required :upload_url, String

        # @!method initialize(expires_at:, file_id:, upload_url:)
        #   Some parameter documentations has been truncated, see
        #   {Dodopayments::Models::Disputes::EvidenceFileUpload} for more details.
        #
        #   The upload URL of one evidence file.
        #
        #   @param expires_at [Time] The time after which the upload URL is not valid.
        #
        #   @param file_id [String] The ID of the evidence file. Put this ID in `files` of `POST
        #   /disputes/{dispute\_
        #
        #   @param upload_url [String] Send the file bytes to this URL with an HTTP PUT request before `expires_at`.
      end
    end
  end
end

# typed: strong

module Dodopayments
  module Models
    module Disputes
      class EvidenceFileUpload < Dodopayments::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::Disputes::EvidenceFileUpload,
              Dodopayments::Internal::AnyHash
            )
          end

        # The time after which the upload URL is not valid.
        sig { returns(Time) }
        attr_accessor :expires_at

        # The ID of the evidence file. Put this ID in `files` of
        # `POST /disputes/{dispute_id}/challenge`.
        sig { returns(String) }
        attr_accessor :file_id

        # Send the file bytes to this URL with an HTTP PUT request before `expires_at`.
        # The file must be a PDF, JPG, PNG or ZIP file of a maximum of 5 MB.
        sig { returns(String) }
        attr_accessor :upload_url

        # The upload URL of one evidence file.
        sig do
          params(expires_at: Time, file_id: String, upload_url: String).returns(
            T.attached_class
          )
        end
        def self.new(
          # The time after which the upload URL is not valid.
          expires_at:,
          # The ID of the evidence file. Put this ID in `files` of
          # `POST /disputes/{dispute_id}/challenge`.
          file_id:,
          # Send the file bytes to this URL with an HTTP PUT request before `expires_at`.
          # The file must be a PDF, JPG, PNG or ZIP file of a maximum of 5 MB.
          upload_url:
        )
        end

        sig do
          override.returns(
            { expires_at: Time, file_id: String, upload_url: String }
          )
        end
        def to_hash
        end
      end
    end
  end
end

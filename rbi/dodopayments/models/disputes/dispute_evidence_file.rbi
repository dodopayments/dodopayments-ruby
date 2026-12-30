# typed: strong

module Dodopayments
  module Models
    DisputeEvidenceFile = Disputes::DisputeEvidenceFile

    module Disputes
      class DisputeEvidenceFile < Dodopayments::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::Disputes::DisputeEvidenceFile,
              Dodopayments::Internal::AnyHash
            )
          end

        # The ID of the file. Only the dashboard can download the file.
        sig { returns(String) }
        attr_accessor :file_id

        # The content type of the file, for example `application/pdf`. Null for a file of
        # an evidence from before the file list.
        sig { returns(T.nilable(String)) }
        attr_accessor :content_type

        # The type of the file.
        sig do
          returns(
            T.nilable(Dodopayments::Disputes::EvidenceFileType::TaggedSymbol)
          )
        end
        attr_accessor :evidence_type

        # The file name. Null for a file of an evidence from before the file list.
        sig { returns(T.nilable(String)) }
        attr_accessor :file_name

        # The size of the file in bytes. Null for a file of an evidence from before the
        # file list.
        sig { returns(T.nilable(Integer)) }
        attr_accessor :size_bytes

        # A file of the evidence in a response.
        sig do
          params(
            file_id: String,
            content_type: T.nilable(String),
            evidence_type:
              T.nilable(Dodopayments::Disputes::EvidenceFileType::OrSymbol),
            file_name: T.nilable(String),
            size_bytes: T.nilable(Integer)
          ).returns(T.attached_class)
        end
        def self.new(
          # The ID of the file. Only the dashboard can download the file.
          file_id:,
          # The content type of the file, for example `application/pdf`. Null for a file of
          # an evidence from before the file list.
          content_type: nil,
          # The type of the file.
          evidence_type: nil,
          # The file name. Null for a file of an evidence from before the file list.
          file_name: nil,
          # The size of the file in bytes. Null for a file of an evidence from before the
          # file list.
          size_bytes: nil
        )
        end

        sig do
          override.returns(
            {
              file_id: String,
              content_type: T.nilable(String),
              evidence_type:
                T.nilable(
                  Dodopayments::Disputes::EvidenceFileType::TaggedSymbol
                ),
              file_name: T.nilable(String),
              size_bytes: T.nilable(Integer)
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end

# typed: strong

module Dodopayments
  module Models
    module Disputes
      class EvidenceFileInput < Dodopayments::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::Disputes::EvidenceFileInput,
              Dodopayments::Internal::AnyHash
            )
          end

        # The ID of the uploaded file, from `POST /disputes/{dispute_id}/evidence-files`
        # or `POST /dashboard/private-files`.
        sig { returns(String) }
        attr_accessor :file_id

        # The file name to show, for example `receipt.pdf`.
        sig { returns(String) }
        attr_accessor :file_name

        # The type of the file.
        sig do
          returns(T.nilable(Dodopayments::Disputes::EvidenceFileType::OrSymbol))
        end
        attr_accessor :evidence_type

        # A file of the evidence in the request.
        sig do
          params(
            file_id: String,
            file_name: String,
            evidence_type:
              T.nilable(Dodopayments::Disputes::EvidenceFileType::OrSymbol)
          ).returns(T.attached_class)
        end
        def self.new(
          # The ID of the uploaded file, from `POST /disputes/{dispute_id}/evidence-files`
          # or `POST /dashboard/private-files`.
          file_id:,
          # The file name to show, for example `receipt.pdf`.
          file_name:,
          # The type of the file.
          evidence_type: nil
        )
        end

        sig do
          override.returns(
            {
              file_id: String,
              file_name: String,
              evidence_type:
                T.nilable(Dodopayments::Disputes::EvidenceFileType::OrSymbol)
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end

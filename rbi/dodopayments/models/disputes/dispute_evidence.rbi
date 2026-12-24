# typed: strong

module Dodopayments
  module Models
    DisputeEvidence = Disputes::DisputeEvidence

    module Disputes
      class DisputeEvidence < Dodopayments::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::Disputes::DisputeEvidence,
              Dodopayments::Internal::AnyHash
            )
          end

        # Unique identifier for the evidence record
        sig { returns(String) }
        attr_accessor :id

        # When the evidence was created
        sig { returns(Time) }
        attr_accessor :created_at

        # The files of the evidence. For an evidence from before the file list, the files
        # are `evidence_doc_id` and `access_log_id`.
        sig { returns(T::Array[Dodopayments::Disputes::DisputeEvidenceFile]) }
        attr_accessor :files

        # UUID of the access log
        sig { returns(T.nilable(String)) }
        attr_accessor :access_log_id

        # The dispute ID this evidence is associated with
        sig { returns(T.nilable(String)) }
        attr_accessor :dispute_id

        # UUID of the evidence document
        sig { returns(T.nilable(String)) }
        attr_accessor :evidence_doc_id

        # Details about the product or service
        sig { returns(T.nilable(String)) }
        attr_accessor :product_service_details

        # Product type
        sig { returns(T.nilable(String)) }
        attr_accessor :product_type

        # Reason why the merchant believes they should win the dispute
        sig { returns(T.nilable(String)) }
        attr_accessor :reason_to_win

        # Remarks about the evidence
        sig { returns(T.nilable(String)) }
        attr_accessor :remarks

        sig do
          params(
            id: String,
            created_at: Time,
            files:
              T::Array[Dodopayments::Disputes::DisputeEvidenceFile::OrHash],
            access_log_id: T.nilable(String),
            dispute_id: T.nilable(String),
            evidence_doc_id: T.nilable(String),
            product_service_details: T.nilable(String),
            product_type: T.nilable(String),
            reason_to_win: T.nilable(String),
            remarks: T.nilable(String)
          ).returns(T.attached_class)
        end
        def self.new(
          # Unique identifier for the evidence record
          id:,
          # When the evidence was created
          created_at:,
          # The files of the evidence. For an evidence from before the file list, the files
          # are `evidence_doc_id` and `access_log_id`.
          files:,
          # UUID of the access log
          access_log_id: nil,
          # The dispute ID this evidence is associated with
          dispute_id: nil,
          # UUID of the evidence document
          evidence_doc_id: nil,
          # Details about the product or service
          product_service_details: nil,
          # Product type
          product_type: nil,
          # Reason why the merchant believes they should win the dispute
          reason_to_win: nil,
          # Remarks about the evidence
          remarks: nil
        )
        end

        sig do
          override.returns(
            {
              id: String,
              created_at: Time,
              files: T::Array[Dodopayments::Disputes::DisputeEvidenceFile],
              access_log_id: T.nilable(String),
              dispute_id: T.nilable(String),
              evidence_doc_id: T.nilable(String),
              product_service_details: T.nilable(String),
              product_type: T.nilable(String),
              reason_to_win: T.nilable(String),
              remarks: T.nilable(String)
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end

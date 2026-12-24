# typed: strong

module Dodopayments
  module Models
    class DisputeChallengeParams < Dodopayments::Internal::Type::BaseModel
      extend Dodopayments::Internal::Type::RequestParameters::Converter
      include Dodopayments::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::DisputeChallengeParams,
            Dodopayments::Internal::AnyHash
          )
        end

      sig { returns(String) }
      attr_accessor :dispute_id

      # The files of the evidence, a maximum of 10. Each file must be a PDF, JPG, PNG or
      # ZIP file of 5 MB or less. Get each `file_id` from
      # `POST /disputes/{dispute_id}/evidence-files`.
      sig do
        returns(T.nilable(T::Array[Dodopayments::Disputes::EvidenceFileInput]))
      end
      attr_accessor :files

      # Details about the product or the service.
      sig { returns(T.nilable(String)) }
      attr_accessor :product_service_details

      # The type of the product or of the service.
      sig { returns(T.nilable(String)) }
      attr_accessor :product_type

      # The reason that the merchant gives to win the dispute.
      sig { returns(T.nilable(String)) }
      attr_accessor :reason_to_win

      # Remarks about the evidence.
      sig { returns(T.nilable(String)) }
      attr_accessor :remarks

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
        ).returns(T.attached_class)
      end
      def self.new(
        dispute_id:,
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

      sig do
        override.returns(
          {
            dispute_id: String,
            files:
              T.nilable(T::Array[Dodopayments::Disputes::EvidenceFileInput]),
            product_service_details: T.nilable(String),
            product_type: T.nilable(String),
            reason_to_win: T.nilable(String),
            remarks: T.nilable(String),
            request_options: Dodopayments::RequestOptions
          }
        )
      end
      def to_hash
      end
    end
  end
end

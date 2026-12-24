# typed: strong

module Dodopayments
  module Resources
    class Disputes
      class Evidences
        # Get one evidence of a dispute.
        sig do
          params(
            evidence_id: String,
            dispute_id: String,
            request_options: Dodopayments::RequestOptions::OrHash
          ).returns(Dodopayments::Disputes::DisputeEvidence)
        end
        def retrieve(
          # Evidence ID
          evidence_id,
          # Dispute ID
          dispute_id:,
          request_options: {}
        )
        end

        # List the evidences of a dispute, newest first.
        sig do
          params(
            dispute_id: String,
            page_number: Integer,
            page_size: Integer,
            request_options: Dodopayments::RequestOptions::OrHash
          ).returns(
            Dodopayments::Internal::DefaultPageNumberPagination[
              Dodopayments::Disputes::DisputeEvidence
            ]
          )
        end
        def list(
          # Dispute ID
          dispute_id,
          # Page number default is 0
          page_number: nil,
          # Page size default is 10 max is 100
          page_size: nil,
          request_options: {}
        )
        end

        # @api private
        sig { params(client: Dodopayments::Client).returns(T.attached_class) }
        def self.new(client:)
        end
      end
    end
  end
end

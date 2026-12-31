# typed: strong

module Dodopayments
  module Resources
    class Disputes
      class EvidenceFiles
        # Create an upload URL for one evidence file of the dispute. Upload the file to
        # this URL. Then send its `file_id` in the challenge request.
        sig do
          params(
            dispute_id: String,
            request_options: Dodopayments::RequestOptions::OrHash
          ).returns(Dodopayments::Disputes::EvidenceFileUpload)
        end
        def create(
          # Dispute ID
          dispute_id,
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

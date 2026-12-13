# typed: strong

module Dodopayments
  module Resources
    class Me
      # Gives the business, the mode and the credential of the API key or OAuth token
      # that makes the request. It needs no scope.
      sig do
        params(request_options: Dodopayments::RequestOptions::OrHash).returns(
          Dodopayments::MeResponse
        )
      end
      def retrieve(request_options: {})
      end

      # @api private
      sig { params(client: Dodopayments::Client).returns(T.attached_class) }
      def self.new(client:)
      end
    end
  end
end

# frozen_string_literal: true

module Dodopayments
  module Resources
    class Me
      # Gives the business, the mode and the credential of the API key or OAuth token
      # that makes the request. It needs no scope.
      #
      # @overload retrieve(request_options: {})
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::MeResponse]
      #
      # @see Dodopayments::Models::MeRetrieveParams
      def retrieve(params = {})
        @client.request(
          method: :get,
          path: "me",
          model: Dodopayments::MeResponse,
          options: params[:request_options]
        )
      end

      # @api private
      #
      # @param client [Dodopayments::Client]
      def initialize(client:)
        @client = client
      end
    end
  end
end

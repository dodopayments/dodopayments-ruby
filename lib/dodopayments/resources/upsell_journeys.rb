# frozen_string_literal: true

module Dodopayments
  module Resources
    class UpsellJourneys
      # Gives the offers that a customer got after a first payment, with the payments of
      # each offer.
      #
      # @overload retrieve(id, request_options: {})
      #
      # @param id [String] The upsell journey ID
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::UpsellJourney]
      #
      # @see Dodopayments::Models::UpsellJourneyRetrieveParams
      def retrieve(id, params = {})
        @client.request(
          method: :get,
          path: ["upsell-journeys/%1$s", id],
          model: Dodopayments::UpsellJourney,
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

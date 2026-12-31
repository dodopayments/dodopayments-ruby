# typed: strong

module Dodopayments
  module Resources
    class UpsellJourneys
      # Gives the offers that a customer got after a first payment, with the payments of
      # each offer.
      sig do
        params(
          id: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::UpsellJourney)
      end
      def retrieve(
        # The upsell journey ID
        id,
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

# frozen_string_literal: true

module Dodopayments
  module Resources
    class Brands
      class Policies
        # Get the current policy links of a brand.
        #
        # @overload retrieve(id, request_options: {})
        #
        # @param id [String] Brand Id. The business id is the primary brand.
        #
        # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Dodopayments::Models::Brands::BrandPolicies]
        #
        # @see Dodopayments::Models::Brands::PolicyRetrieveParams
        def retrieve(id, params = {})
          @client.request(
            method: :get,
            path: ["brands/%1$s/policies", id],
            model: Dodopayments::Brands::BrandPolicies,
            options: params[:request_options]
          )
        end

        # Some parameter documentations has been truncated, see
        # {Dodopayments::Models::Brands::PolicyUpdateParams} for more details.
        #
        # Add a version of the policy links of a brand. The checkout shows these links
        # when the session has `require_terms_acceptance`. A request equal to the current
        # links adds no version.
        #
        # @overload update(id, terms_of_service:, privacy_policy: nil, refund_policy: nil, request_options: {})
        #
        # @param id [String] Brand Id. The business id is the primary brand.
        #
        # @param terms_of_service [String] URL of the Terms of Service page. Only http and https URLs are valid.
        #
        # @param privacy_policy [String, nil] URL of the Privacy Policy page. Only http and https URLs are valid. An empty val
        #
        # @param refund_policy [String, nil] URL of the Refund Policy page. Only http and https URLs are valid. An empty valu
        #
        # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Dodopayments::Models::Brands::BrandPolicies]
        #
        # @see Dodopayments::Models::Brands::PolicyUpdateParams
        def update(id, params)
          parsed, options = Dodopayments::Brands::PolicyUpdateParams.dump_request(params)
          @client.request(
            method: :put,
            path: ["brands/%1$s/policies", id],
            body: parsed,
            model: Dodopayments::Brands::BrandPolicies,
            options: options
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
end

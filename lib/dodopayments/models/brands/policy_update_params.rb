# frozen_string_literal: true

module Dodopayments
  module Models
    module Brands
      # @see Dodopayments::Resources::Brands::Policies#update
      class PolicyUpdateParams < Dodopayments::Internal::Type::BaseModel
        extend Dodopayments::Internal::Type::RequestParameters::Converter
        include Dodopayments::Internal::Type::RequestParameters

        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute terms_of_service
        #   URL of the Terms of Service page. Only http and https URLs are valid.
        #
        #   @return [String]
        required :terms_of_service, String

        # @!attribute privacy_policy
        #   URL of the Privacy Policy page. Only http and https URLs are valid. An empty
        #   value is no link.
        #
        #   @return [String, nil]
        optional :privacy_policy, String, nil?: true

        # @!attribute refund_policy
        #   URL of the Refund Policy page. Only http and https URLs are valid. An empty
        #   value is no link.
        #
        #   @return [String, nil]
        optional :refund_policy, String, nil?: true

        # @!method initialize(id:, terms_of_service:, privacy_policy: nil, refund_policy: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Dodopayments::Models::Brands::PolicyUpdateParams} for more details.
        #
        #   @param id [String]
        #
        #   @param terms_of_service [String] URL of the Terms of Service page. Only http and https URLs are valid.
        #
        #   @param privacy_policy [String, nil] URL of the Privacy Policy page. Only http and https URLs are valid. An empty val
        #
        #   @param refund_policy [String, nil] URL of the Refund Policy page. Only http and https URLs are valid. An empty valu
        #
        #   @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end

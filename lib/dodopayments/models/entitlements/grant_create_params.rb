# frozen_string_literal: true

module Dodopayments
  module Models
    module Entitlements
      # @see Dodopayments::Resources::Entitlements::Grants#create
      class GrantCreateParams < Dodopayments::Internal::Type::BaseModel
        extend Dodopayments::Internal::Type::RequestParameters::Converter
        include Dodopayments::Internal::Type::RequestParameters

        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute customer_id
        #   The customer that gets the entitlement.
        #
        #   @return [String]
        required :customer_id, String

        # @!attribute subscription_id
        #   A subscription of the customer whose current product has the entitlement. The
        #   grant then follows the subscription: Dodo revokes it on hold and restores it on
        #   resume. Omit it for a grant that stays until you revoke it.
        #
        #   @return [String, nil]
        optional :subscription_id, String, nil?: true

        # @!method initialize(id:, customer_id:, subscription_id: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Dodopayments::Models::Entitlements::GrantCreateParams} for more details.
        #
        #   @param id [String]
        #
        #   @param customer_id [String] The customer that gets the entitlement.
        #
        #   @param subscription_id [String, nil] A subscription of the customer whose current product has the entitlement. The gr
        #
        #   @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end

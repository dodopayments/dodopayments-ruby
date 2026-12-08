# frozen_string_literal: true

module Dodopayments
  module Models
    class AcceptedPolicy < Dodopayments::Internal::Type::BaseModel
      # @!attribute brand_id
      #   The brand of the links. The business id is the primary brand.
      #
      #   @return [String]
      required :brand_id, String

      # @!attribute terms_of_service
      #
      #   @return [String]
      required :terms_of_service, String

      # @!attribute privacy_policy
      #
      #   @return [String, nil]
      optional :privacy_policy, String, nil?: true

      # @!attribute refund_policy
      #
      #   @return [String, nil]
      optional :refund_policy, String, nil?: true

      # @!method initialize(brand_id:, terms_of_service:, privacy_policy: nil, refund_policy: nil)
      #   The policy links of one brand that the customer accepted at checkout.
      #
      #   @param brand_id [String] The brand of the links. The business id is the primary brand.
      #
      #   @param terms_of_service [String]
      #
      #   @param privacy_policy [String, nil]
      #
      #   @param refund_policy [String, nil]
    end
  end
end

# frozen_string_literal: true

module Dodopayments
  module Models
    module Brands
      # @see Dodopayments::Resources::Brands::Policies#retrieve
      class BrandPolicies < Dodopayments::Internal::Type::BaseModel
        # @!attribute brand_id
        #   The brand of the links. The business id is the primary brand.
        #
        #   @return [String]
        required :brand_id, String

        # @!attribute policies
        #   The policy links of one version.
        #
        #   @return [Dodopayments::Models::Brands::BrandPolicies::Policies]
        required :policies, -> { Dodopayments::Brands::BrandPolicies::Policies }

        # @!attribute updated_at
        #   The time when this version was added.
        #
        #   @return [Time]
        required :updated_at, Time

        # @!method initialize(brand_id:, policies:, updated_at:)
        #   The current version of the policy links of a brand.
        #
        #   @param brand_id [String] The brand of the links. The business id is the primary brand.
        #
        #   @param policies [Dodopayments::Models::Brands::BrandPolicies::Policies] The policy links of one version.
        #
        #   @param updated_at [Time] The time when this version was added.

        # @see Dodopayments::Models::Brands::BrandPolicies#policies
        class Policies < Dodopayments::Internal::Type::BaseModel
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

          # @!method initialize(terms_of_service:, privacy_policy: nil, refund_policy: nil)
          #   The policy links of one version.
          #
          #   @param terms_of_service [String]
          #   @param privacy_policy [String, nil]
          #   @param refund_policy [String, nil]
        end
      end
    end

    BrandPolicies = Brands::BrandPolicies
  end
end

# typed: strong

module Dodopayments
  module Resources
    class Brands
      class Policies
        # Get the current policy links of a brand.
        sig do
          params(
            id: String,
            request_options: Dodopayments::RequestOptions::OrHash
          ).returns(Dodopayments::Brands::BrandPolicies)
        end
        def retrieve(
          # Brand Id. The business id is the primary brand.
          id,
          request_options: {}
        )
        end

        # Add a version of the policy links of a brand. The checkout shows these links
        # when the session has `require_terms_acceptance`. A request equal to the current
        # links adds no version.
        sig do
          params(
            id: String,
            terms_of_service: String,
            privacy_policy: T.nilable(String),
            refund_policy: T.nilable(String),
            request_options: Dodopayments::RequestOptions::OrHash
          ).returns(Dodopayments::Brands::BrandPolicies)
        end
        def update(
          # Brand Id. The business id is the primary brand.
          id,
          # URL of the Terms of Service page. Only http and https URLs are valid.
          terms_of_service:,
          # URL of the Privacy Policy page. Only http and https URLs are valid. An empty
          # value is no link.
          privacy_policy: nil,
          # URL of the Refund Policy page. Only http and https URLs are valid. An empty
          # value is no link.
          refund_policy: nil,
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

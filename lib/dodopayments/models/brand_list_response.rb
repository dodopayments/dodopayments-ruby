# frozen_string_literal: true

module Dodopayments
  module Models
    # @see Dodopayments::Resources::Brands#list
    class BrandListResponse < Dodopayments::Internal::Type::BaseModel
      # @!attribute items
      #   List of brands for this business
      #
      #   @return [Array<Dodopayments::Models::Brand>]
      required :items, -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::Brand] }

      # @!attribute website_domains
      #   The active website domains of the business, the oldest first. The `brand_id` of
      #   each domain is its brand, and the business id is the primary brand. The response
      #   does not have this field while website approval is not available.
      #
      #   @return [Array<Dodopayments::Models::BrandListResponse::WebsiteDomain>, nil]
      optional :website_domains,
               -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::Models::BrandListResponse::WebsiteDomain] }

      # @!method initialize(items:, website_domains: nil)
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::BrandListResponse} for more details.
      #
      #   @param items [Array<Dodopayments::Models::Brand>] List of brands for this business
      #
      #   @param website_domains [Array<Dodopayments::Models::BrandListResponse::WebsiteDomain>] The active website domains of the business, the oldest first. The `brand_id` of

      class WebsiteDomain < Dodopayments::Internal::Type::BaseModel
        # @!attribute appeal_allowed
        #   False when the reviewer failed the domain with no appeal.
        #
        #   @return [Boolean]
        required :appeal_allowed, Dodopayments::Internal::Type::Boolean

        # @!attribute brand_id
        #   The brand of the domain. The business id is the primary brand.
        #
        #   @return [String]
        required :brand_id, String

        # @!attribute can_appeal
        #   True when the merchant can send an appeal now. A domain gets one appeal.
        #
        #   @return [Boolean]
        required :can_appeal, Dodopayments::Internal::Type::Boolean

        # @!attribute can_resubmit
        #   True when the reviewer lets the merchant change this on hold or failed domain
        #   and submit it again. The merchant deletes it and adds the changed domain, which
        #   gets a new review.
        #
        #   @return [Boolean]
        required :can_resubmit, Dodopayments::Internal::Type::Boolean

        # @!attribute created_at
        #
        #   @return [Time]
        required :created_at, Time

        # @!attribute domain_name
        #   The normalized name, for example `cakecoco.com`.
        #
        #   @return [String]
        required :domain_name, String

        # @!attribute shared_host
        #   True when a shared host, for example `vercel.app`, gives the domain. The
        #   approval applies only to this host.
        #
        #   @return [Boolean]
        required :shared_host, Dodopayments::Internal::Type::Boolean

        # @!attribute status
        #   The review state of a website domain. The order matches the Postgres enum.
        #
        #   @return [Symbol, Dodopayments::Models::BrandListResponse::WebsiteDomain::Status]
        required :status, enum: -> { Dodopayments::Models::BrandListResponse::WebsiteDomain::Status }

        # @!attribute submitted_urls
        #   The pages that the merchant sent, the oldest first, for example
        #   `https://cakecoco.com/pricing`. The review is for the full host. Empty for a
        #   domain that Dodo Payments found in earlier payments, and for a domain that is
        #   older than this field.
        #
        #   @return [Array<String>]
        required :submitted_urls, Dodopayments::Internal::Type::ArrayOf[String]

        # @!attribute website_domain_id
        #
        #   @return [String]
        required :website_domain_id, String

        # @!attribute appeal
        #   The last appeal of the domain. Null when the domain has no appeal, and after a
        #   reviewer reopened the domain.
        #
        #   @return [Dodopayments::Models::BrandListResponse::WebsiteDomain::Appeal, nil]
        optional :appeal, -> { Dodopayments::Models::BrandListResponse::WebsiteDomain::Appeal }, nil?: true

        # @!attribute failure_reason
        #   The reason of a failed review.
        #
        #   @return [String, nil]
        optional :failure_reason, String, nil?: true

        # @!attribute hold_reason
        #   The reason of an on hold domain. The merchant answers the request for
        #   information.
        #
        #   @return [String, nil]
        optional :hold_reason, String, nil?: true

        # @!method initialize(appeal_allowed:, brand_id:, can_appeal:, can_resubmit:, created_at:, domain_name:, shared_host:, status:, submitted_urls:, website_domain_id:, appeal: nil, failure_reason: nil, hold_reason: nil)
        #   Some parameter documentations has been truncated, see
        #   {Dodopayments::Models::BrandListResponse::WebsiteDomain} for more details.
        #
        #   @param appeal_allowed [Boolean] False when the reviewer failed the domain with no appeal.
        #
        #   @param brand_id [String] The brand of the domain. The business id is the primary brand.
        #
        #   @param can_appeal [Boolean] True when the merchant can send an appeal now. A domain gets one appeal.
        #
        #   @param can_resubmit [Boolean] True when the reviewer lets the merchant change this on hold or failed domain an
        #
        #   @param created_at [Time]
        #
        #   @param domain_name [String] The normalized name, for example `cakecoco.com`.
        #
        #   @param shared_host [Boolean] True when a shared host, for example `vercel.app`, gives the domain. The approva
        #
        #   @param status [Symbol, Dodopayments::Models::BrandListResponse::WebsiteDomain::Status] The review state of a website domain. The order matches the Postgres enum.
        #
        #   @param submitted_urls [Array<String>] The pages that the merchant sent, the oldest first, for example
        #
        #   @param website_domain_id [String]
        #
        #   @param appeal [Dodopayments::Models::BrandListResponse::WebsiteDomain::Appeal, nil] The last appeal of the domain. Null when the domain has no appeal, and after a r
        #
        #   @param failure_reason [String, nil] The reason of a failed review.
        #
        #   @param hold_reason [String, nil] The reason of an on hold domain. The merchant answers the request for informatio

        # The review state of a website domain. The order matches the Postgres enum.
        #
        # @see Dodopayments::Models::BrandListResponse::WebsiteDomain#status
        module Status
          extend Dodopayments::Internal::Type::Enum

          DRAFT = :draft
          UNDER_REVIEW = :under_review
          ON_HOLD = :on_hold
          APPROVED = :approved
          FAILED = :failed

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see Dodopayments::Models::BrandListResponse::WebsiteDomain#appeal
        class Appeal < Dodopayments::Internal::Type::BaseModel
          # @!attribute note
          #   What the merchant changed after the failed review.
          #
          #   @return [String]
          required :note, String

          # @!attribute sent_at
          #
          #   @return [Time]
          required :sent_at, Time

          # @!attribute status
          #
          #   @return [Symbol, Dodopayments::Models::BrandListResponse::WebsiteDomain::Appeal::Status]
          required :status, enum: -> { Dodopayments::Models::BrandListResponse::WebsiteDomain::Appeal::Status }

          # @!attribute decided_at
          #   Null while the appeal waits for a review.
          #
          #   @return [Time, nil]
          optional :decided_at, Time, nil?: true

          # @!attribute url
          #   A page of the domain that shows the change.
          #
          #   @return [String, nil]
          optional :url, String, nil?: true

          # @!method initialize(note:, sent_at:, status:, decided_at: nil, url: nil)
          #   The last appeal of the domain. Null when the domain has no appeal, and after a
          #   reviewer reopened the domain.
          #
          #   @param note [String] What the merchant changed after the failed review.
          #
          #   @param sent_at [Time]
          #
          #   @param status [Symbol, Dodopayments::Models::BrandListResponse::WebsiteDomain::Appeal::Status]
          #
          #   @param decided_at [Time, nil] Null while the appeal waits for a review.
          #
          #   @param url [String, nil] A page of the domain that shows the change.

          # @see Dodopayments::Models::BrandListResponse::WebsiteDomain::Appeal#status
          module Status
            extend Dodopayments::Internal::Type::Enum

            PENDING = :pending
            APPROVED = :approved
            REJECTED = :rejected

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end
    end
  end
end

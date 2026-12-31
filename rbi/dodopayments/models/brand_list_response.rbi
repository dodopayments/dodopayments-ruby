# typed: strong

module Dodopayments
  module Models
    class BrandListResponse < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::Models::BrandListResponse,
            Dodopayments::Internal::AnyHash
          )
        end

      # List of brands for this business
      sig { returns(T::Array[Dodopayments::Brand]) }
      attr_accessor :items

      # The active website domains of the business, the oldest first. The `brand_id` of
      # each domain is its brand, and the business id is the primary brand. The response
      # does not have this field while website approval is not available.
      sig do
        returns(
          T.nilable(
            T::Array[Dodopayments::Models::BrandListResponse::WebsiteDomain]
          )
        )
      end
      attr_reader :website_domains

      sig do
        params(
          website_domains:
            T::Array[
              Dodopayments::Models::BrandListResponse::WebsiteDomain::OrHash
            ]
        ).void
      end
      attr_writer :website_domains

      sig do
        params(
          items: T::Array[Dodopayments::Brand::OrHash],
          website_domains:
            T::Array[
              Dodopayments::Models::BrandListResponse::WebsiteDomain::OrHash
            ]
        ).returns(T.attached_class)
      end
      def self.new(
        # List of brands for this business
        items:,
        # The active website domains of the business, the oldest first. The `brand_id` of
        # each domain is its brand, and the business id is the primary brand. The response
        # does not have this field while website approval is not available.
        website_domains: nil
      )
      end

      sig do
        override.returns(
          {
            items: T::Array[Dodopayments::Brand],
            website_domains:
              T::Array[Dodopayments::Models::BrandListResponse::WebsiteDomain]
          }
        )
      end
      def to_hash
      end

      class WebsiteDomain < Dodopayments::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::Models::BrandListResponse::WebsiteDomain,
              Dodopayments::Internal::AnyHash
            )
          end

        # False when the reviewer failed the domain with no appeal.
        sig { returns(T::Boolean) }
        attr_accessor :appeal_allowed

        # The brand of the domain. The business id is the primary brand.
        sig { returns(String) }
        attr_accessor :brand_id

        # True when the merchant can send an appeal now. A domain gets one appeal.
        sig { returns(T::Boolean) }
        attr_accessor :can_appeal

        # True when the reviewer lets the merchant change this on hold or failed domain
        # and submit it again. The merchant deletes it and adds the changed domain, which
        # gets a new review.
        sig { returns(T::Boolean) }
        attr_accessor :can_resubmit

        sig { returns(Time) }
        attr_accessor :created_at

        # The normalized name, for example `cakecoco.com`.
        sig { returns(String) }
        attr_accessor :domain_name

        # True when a shared host, for example `vercel.app`, gives the domain. The
        # approval applies only to this host.
        sig { returns(T::Boolean) }
        attr_accessor :shared_host

        # The review state of a website domain. The order matches the Postgres enum.
        sig do
          returns(
            Dodopayments::Models::BrandListResponse::WebsiteDomain::Status::TaggedSymbol
          )
        end
        attr_accessor :status

        # The pages that the merchant sent, the oldest first, for example
        # `https://cakecoco.com/pricing`. The review is for the full host. Empty for a
        # domain that Dodo Payments found in earlier payments, and for a domain that is
        # older than this field.
        sig { returns(T::Array[String]) }
        attr_accessor :submitted_urls

        sig { returns(String) }
        attr_accessor :website_domain_id

        # The last appeal of the domain. Null when the domain has no appeal, and after a
        # reviewer reopened the domain.
        sig do
          returns(
            T.nilable(
              Dodopayments::Models::BrandListResponse::WebsiteDomain::Appeal
            )
          )
        end
        attr_reader :appeal

        sig do
          params(
            appeal:
              T.nilable(
                Dodopayments::Models::BrandListResponse::WebsiteDomain::Appeal::OrHash
              )
          ).void
        end
        attr_writer :appeal

        # The reason of a failed review.
        sig { returns(T.nilable(String)) }
        attr_accessor :failure_reason

        # The reason of an on hold domain. The merchant answers the request for
        # information.
        sig { returns(T.nilable(String)) }
        attr_accessor :hold_reason

        sig do
          params(
            appeal_allowed: T::Boolean,
            brand_id: String,
            can_appeal: T::Boolean,
            can_resubmit: T::Boolean,
            created_at: Time,
            domain_name: String,
            shared_host: T::Boolean,
            status:
              Dodopayments::Models::BrandListResponse::WebsiteDomain::Status::OrSymbol,
            submitted_urls: T::Array[String],
            website_domain_id: String,
            appeal:
              T.nilable(
                Dodopayments::Models::BrandListResponse::WebsiteDomain::Appeal::OrHash
              ),
            failure_reason: T.nilable(String),
            hold_reason: T.nilable(String)
          ).returns(T.attached_class)
        end
        def self.new(
          # False when the reviewer failed the domain with no appeal.
          appeal_allowed:,
          # The brand of the domain. The business id is the primary brand.
          brand_id:,
          # True when the merchant can send an appeal now. A domain gets one appeal.
          can_appeal:,
          # True when the reviewer lets the merchant change this on hold or failed domain
          # and submit it again. The merchant deletes it and adds the changed domain, which
          # gets a new review.
          can_resubmit:,
          created_at:,
          # The normalized name, for example `cakecoco.com`.
          domain_name:,
          # True when a shared host, for example `vercel.app`, gives the domain. The
          # approval applies only to this host.
          shared_host:,
          # The review state of a website domain. The order matches the Postgres enum.
          status:,
          # The pages that the merchant sent, the oldest first, for example
          # `https://cakecoco.com/pricing`. The review is for the full host. Empty for a
          # domain that Dodo Payments found in earlier payments, and for a domain that is
          # older than this field.
          submitted_urls:,
          website_domain_id:,
          # The last appeal of the domain. Null when the domain has no appeal, and after a
          # reviewer reopened the domain.
          appeal: nil,
          # The reason of a failed review.
          failure_reason: nil,
          # The reason of an on hold domain. The merchant answers the request for
          # information.
          hold_reason: nil
        )
        end

        sig do
          override.returns(
            {
              appeal_allowed: T::Boolean,
              brand_id: String,
              can_appeal: T::Boolean,
              can_resubmit: T::Boolean,
              created_at: Time,
              domain_name: String,
              shared_host: T::Boolean,
              status:
                Dodopayments::Models::BrandListResponse::WebsiteDomain::Status::TaggedSymbol,
              submitted_urls: T::Array[String],
              website_domain_id: String,
              appeal:
                T.nilable(
                  Dodopayments::Models::BrandListResponse::WebsiteDomain::Appeal
                ),
              failure_reason: T.nilable(String),
              hold_reason: T.nilable(String)
            }
          )
        end
        def to_hash
        end

        # The review state of a website domain. The order matches the Postgres enum.
        module Status
          extend Dodopayments::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Dodopayments::Models::BrandListResponse::WebsiteDomain::Status
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          DRAFT =
            T.let(
              :draft,
              Dodopayments::Models::BrandListResponse::WebsiteDomain::Status::TaggedSymbol
            )
          UNDER_REVIEW =
            T.let(
              :under_review,
              Dodopayments::Models::BrandListResponse::WebsiteDomain::Status::TaggedSymbol
            )
          ON_HOLD =
            T.let(
              :on_hold,
              Dodopayments::Models::BrandListResponse::WebsiteDomain::Status::TaggedSymbol
            )
          APPROVED =
            T.let(
              :approved,
              Dodopayments::Models::BrandListResponse::WebsiteDomain::Status::TaggedSymbol
            )
          FAILED =
            T.let(
              :failed,
              Dodopayments::Models::BrandListResponse::WebsiteDomain::Status::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Dodopayments::Models::BrandListResponse::WebsiteDomain::Status::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        class Appeal < Dodopayments::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Dodopayments::Models::BrandListResponse::WebsiteDomain::Appeal,
                Dodopayments::Internal::AnyHash
              )
            end

          # What the merchant changed after the failed review.
          sig { returns(String) }
          attr_accessor :note

          sig { returns(Time) }
          attr_accessor :sent_at

          sig do
            returns(
              Dodopayments::Models::BrandListResponse::WebsiteDomain::Appeal::Status::TaggedSymbol
            )
          end
          attr_accessor :status

          # Null while the appeal waits for a review.
          sig { returns(T.nilable(Time)) }
          attr_accessor :decided_at

          # A page of the domain that shows the change.
          sig { returns(T.nilable(String)) }
          attr_accessor :url

          # The last appeal of the domain. Null when the domain has no appeal, and after a
          # reviewer reopened the domain.
          sig do
            params(
              note: String,
              sent_at: Time,
              status:
                Dodopayments::Models::BrandListResponse::WebsiteDomain::Appeal::Status::OrSymbol,
              decided_at: T.nilable(Time),
              url: T.nilable(String)
            ).returns(T.attached_class)
          end
          def self.new(
            # What the merchant changed after the failed review.
            note:,
            sent_at:,
            status:,
            # Null while the appeal waits for a review.
            decided_at: nil,
            # A page of the domain that shows the change.
            url: nil
          )
          end

          sig do
            override.returns(
              {
                note: String,
                sent_at: Time,
                status:
                  Dodopayments::Models::BrandListResponse::WebsiteDomain::Appeal::Status::TaggedSymbol,
                decided_at: T.nilable(Time),
                url: T.nilable(String)
              }
            )
          end
          def to_hash
          end

          module Status
            extend Dodopayments::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Dodopayments::Models::BrandListResponse::WebsiteDomain::Appeal::Status
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            PENDING =
              T.let(
                :pending,
                Dodopayments::Models::BrandListResponse::WebsiteDomain::Appeal::Status::TaggedSymbol
              )
            APPROVED =
              T.let(
                :approved,
                Dodopayments::Models::BrandListResponse::WebsiteDomain::Appeal::Status::TaggedSymbol
              )
            REJECTED =
              T.let(
                :rejected,
                Dodopayments::Models::BrandListResponse::WebsiteDomain::Appeal::Status::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Dodopayments::Models::BrandListResponse::WebsiteDomain::Appeal::Status::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end
      end
    end
  end
end

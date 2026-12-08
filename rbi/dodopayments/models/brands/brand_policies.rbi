# typed: strong

module Dodopayments
  module Models
    BrandPolicies = Brands::BrandPolicies

    module Brands
      class BrandPolicies < Dodopayments::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::Brands::BrandPolicies,
              Dodopayments::Internal::AnyHash
            )
          end

        # The brand of the links. The business id is the primary brand.
        sig { returns(String) }
        attr_accessor :brand_id

        # The policy links of one version.
        sig { returns(Dodopayments::Brands::BrandPolicies::Policies) }
        attr_reader :policies

        sig do
          params(
            policies: Dodopayments::Brands::BrandPolicies::Policies::OrHash
          ).void
        end
        attr_writer :policies

        # The time when this version was added.
        sig { returns(Time) }
        attr_accessor :updated_at

        # The current version of the policy links of a brand.
        sig do
          params(
            brand_id: String,
            policies: Dodopayments::Brands::BrandPolicies::Policies::OrHash,
            updated_at: Time
          ).returns(T.attached_class)
        end
        def self.new(
          # The brand of the links. The business id is the primary brand.
          brand_id:,
          # The policy links of one version.
          policies:,
          # The time when this version was added.
          updated_at:
        )
        end

        sig do
          override.returns(
            {
              brand_id: String,
              policies: Dodopayments::Brands::BrandPolicies::Policies,
              updated_at: Time
            }
          )
        end
        def to_hash
        end

        class Policies < Dodopayments::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Dodopayments::Brands::BrandPolicies::Policies,
                Dodopayments::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :terms_of_service

          sig { returns(T.nilable(String)) }
          attr_accessor :privacy_policy

          sig { returns(T.nilable(String)) }
          attr_accessor :refund_policy

          # The policy links of one version.
          sig do
            params(
              terms_of_service: String,
              privacy_policy: T.nilable(String),
              refund_policy: T.nilable(String)
            ).returns(T.attached_class)
          end
          def self.new(
            terms_of_service:,
            privacy_policy: nil,
            refund_policy: nil
          )
          end

          sig do
            override.returns(
              {
                terms_of_service: String,
                privacy_policy: T.nilable(String),
                refund_policy: T.nilable(String)
              }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end

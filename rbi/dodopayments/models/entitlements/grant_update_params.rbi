# typed: strong

module Dodopayments
  module Models
    module Entitlements
      class GrantUpdateParams < Dodopayments::Internal::Type::BaseModel
        extend Dodopayments::Internal::Type::RequestParameters::Converter
        include Dodopayments::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::Entitlements::GrantUpdateParams,
              Dodopayments::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :id

        sig { returns(String) }
        attr_accessor :grant_id

        # The fields of the license key of the grant.
        sig do
          returns(
            T.nilable(Dodopayments::Entitlements::GrantUpdateParams::LicenseKey)
          )
        end
        attr_reader :license_key

        sig do
          params(
            license_key:
              T.nilable(
                Dodopayments::Entitlements::GrantUpdateParams::LicenseKey::OrHash
              )
          ).void
        end
        attr_writer :license_key

        # Links the grant and its license key to a subscription of the same customer. The
        # subscription then turns the key off and on, and Dodo makes no second key for it.
        # You cannot send `null`.
        sig { returns(T.nilable(String)) }
        attr_accessor :subscription_id

        sig do
          params(
            id: String,
            grant_id: String,
            license_key:
              T.nilable(
                Dodopayments::Entitlements::GrantUpdateParams::LicenseKey::OrHash
              ),
            subscription_id: T.nilable(String),
            request_options: Dodopayments::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          id:,
          grant_id:,
          # The fields of the license key of the grant.
          license_key: nil,
          # Links the grant and its license key to a subscription of the same customer. The
          # subscription then turns the key off and on, and Dodo makes no second key for it.
          # You cannot send `null`.
          subscription_id: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              id: String,
              grant_id: String,
              license_key:
                T.nilable(
                  Dodopayments::Entitlements::GrantUpdateParams::LicenseKey
                ),
              subscription_id: T.nilable(String),
              request_options: Dodopayments::RequestOptions
            }
          )
        end
        def to_hash
        end

        class LicenseKey < Dodopayments::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Dodopayments::Entitlements::GrantUpdateParams::LicenseKey,
                Dodopayments::Internal::AnyHash
              )
            end

          # The ID of the license key on the platform that you used before Dodo. It must be
          # unique in your business. Use `null` to remove the ID, or omit this field to
          # leave it unchanged.
          sig { returns(T.nilable(String)) }
          attr_accessor :external_license_id

          # The fields of the license key of the grant.
          sig do
            params(external_license_id: T.nilable(String)).returns(
              T.attached_class
            )
          end
          def self.new(
            # The ID of the license key on the platform that you used before Dodo. It must be
            # unique in your business. Use `null` to remove the ID, or omit this field to
            # leave it unchanged.
            external_license_id: nil
          )
          end

          sig { override.returns({ external_license_id: T.nilable(String) }) }
          def to_hash
          end
        end
      end
    end
  end
end

# frozen_string_literal: true

module Dodopayments
  module Models
    module Entitlements
      # @see Dodopayments::Resources::Entitlements::Grants#update
      class GrantUpdateParams < Dodopayments::Internal::Type::BaseModel
        extend Dodopayments::Internal::Type::RequestParameters::Converter
        include Dodopayments::Internal::Type::RequestParameters

        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute grant_id
        #
        #   @return [String]
        required :grant_id, String

        # @!attribute license_key
        #   The fields of the license key of the grant.
        #
        #   @return [Dodopayments::Models::Entitlements::GrantUpdateParams::LicenseKey, nil]
        optional :license_key, -> { Dodopayments::Entitlements::GrantUpdateParams::LicenseKey }, nil?: true

        # @!attribute subscription_id
        #   Links the grant and its license key to a subscription of the same customer. The
        #   subscription then turns the key off and on, and Dodo makes no second key for it.
        #   You cannot send `null`.
        #
        #   @return [String, nil]
        optional :subscription_id, String, nil?: true

        # @!method initialize(id:, grant_id:, license_key: nil, subscription_id: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Dodopayments::Models::Entitlements::GrantUpdateParams} for more details.
        #
        #   @param id [String]
        #
        #   @param grant_id [String]
        #
        #   @param license_key [Dodopayments::Models::Entitlements::GrantUpdateParams::LicenseKey, nil] The fields of the license key of the grant.
        #
        #   @param subscription_id [String, nil] Links the grant and its license key to a subscription of the same customer. The
        #
        #   @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}]

        class LicenseKey < Dodopayments::Internal::Type::BaseModel
          # @!attribute external_license_id
          #   The ID of the license key on the platform that you used before Dodo. It must be
          #   unique in your business. Use `null` to remove the ID, or omit this field to
          #   leave it unchanged.
          #
          #   @return [String, nil]
          optional :external_license_id, String, nil?: true

          # @!method initialize(external_license_id: nil)
          #   Some parameter documentations has been truncated, see
          #   {Dodopayments::Models::Entitlements::GrantUpdateParams::LicenseKey} for more
          #   details.
          #
          #   The fields of the license key of the grant.
          #
          #   @param external_license_id [String, nil] The ID of the license key on the platform that you used before Dodo. It must be
        end
      end
    end
  end
end

# frozen_string_literal: true

module Dodopayments
  module Models
    # @see Dodopayments::Resources::Products#update
    class ProductUpdateParams < Dodopayments::Internal::Type::BaseModel
      extend Dodopayments::Internal::Type::RequestParameters::Converter
      include Dodopayments::Internal::Type::RequestParameters

      # @!attribute id
      #
      #   @return [String]
      required :id, String

      # @!attribute addons
      #   Available Addons for subscription products
      #
      #   @return [Array<String>, nil]
      optional :addons, Dodopayments::Internal::Type::ArrayOf[String], nil?: true

      # @!attribute brand_id
      #
      #   @return [String, nil]
      optional :brand_id, String, nil?: true

      # @!attribute credit_entitlements
      #   Credit entitlements to update (replaces all existing when present) Send empty
      #   array to remove all, omit field to leave unchanged
      #
      #   @return [Array<Dodopayments::Models::AttachCreditEntitlement>, nil]
      optional :credit_entitlements,
               -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::AttachCreditEntitlement] },
               nil?: true

      # @!attribute description
      #   Description of the product, optional and must be at most 1000 characters.
      #
      #   @return [String, nil]
      optional :description, String, nil?: true

      # @!attribute digital_product_delivery
      #   Choose how you would like you digital product delivered
      #
      #   deprecated: use entitlements instead
      #
      #   @return [Dodopayments::Models::ProductUpdateParams::DigitalProductDelivery, nil]
      optional :digital_product_delivery,
               -> { Dodopayments::ProductUpdateParams::DigitalProductDelivery },
               nil?: true

      # @!attribute entitlements
      #   Entitlements to attach (replaces all existing when present) Send empty array to
      #   remove all, omit field to leave unchanged
      #
      #   @return [Array<Dodopayments::Models::AttachProductEntitlement>, nil]
      optional :entitlements,
               -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::AttachProductEntitlement] },
               nil?: true

      # @!attribute image_id
      #   Product image id after its uploaded to S3
      #
      #   @return [String, nil]
      optional :image_id, String, nil?: true

      # @!attribute license_key_activation_message
      #   @deprecated Use the dedicated entitlements API to configure license-key delivery.
      #
      #   Message sent to the customer upon license key activation.
      #
      #   Only applicable if `license_key_enabled` is `true`. This message contains
      #   instructions for activating the license key.
      #
      #   deprecated: use entitlements instead
      #
      #   @return [String, nil]
      optional :license_key_activation_message, String, nil?: true

      # @!attribute license_key_activations_limit
      #   @deprecated Use the dedicated entitlements API to configure license-key delivery.
      #
      #   Limit for the number of activations for the license key.
      #
      #   Only applicable if `license_key_enabled` is `true`. Represents the maximum
      #   number of times the license key can be activated.
      #
      #   deprecated: use entitlements instead
      #
      #   @return [Integer, nil]
      optional :license_key_activations_limit, Integer, nil?: true

      # @!attribute license_key_duration
      #   Duration of the license key if enabled.
      #
      #   Only applicable if `license_key_enabled` is `true`. Represents the duration in
      #   days for which the license key is valid.
      #
      #   deprecated: use entitlements instead
      #
      #   @return [Dodopayments::Models::LicenseKeyDuration, nil]
      optional :license_key_duration, -> { Dodopayments::LicenseKeyDuration }, nil?: true

      # @!attribute license_key_enabled
      #   @deprecated Use the dedicated entitlements API to configure license-key delivery.
      #
      #   Whether the product requires a license key.
      #
      #   If `true`, additional fields related to license key (duration, activations
      #   limit, activation message) become applicable.
      #
      #   deprecated: use entitlements instead
      #
      #   @return [Boolean, nil]
      optional :license_key_enabled, Dodopayments::Internal::Type::Boolean, nil?: true

      # @!attribute metadata
      #   Additional metadata for the product
      #
      #   @return [Hash{Symbol=>String, Float, Boolean}, nil]
      optional :metadata,
               -> { Dodopayments::Internal::Type::HashOf[union: Dodopayments::MetadataItem] },
               nil?: true

      # @!attribute name
      #   Name of the product, optional and must be at most 100 characters.
      #
      #   @return [String, nil]
      optional :name, String, nil?: true

      # @!attribute price
      #   Price details of the product.
      #
      #   @return [Dodopayments::Models::Price::OneTimePrice, Dodopayments::Models::Price::RecurringPrice, Dodopayments::Models::Price::UsageBasedPrice, nil]
      optional :price, union: -> { Dodopayments::Price }, nil?: true

      # @!attribute pricing_mode
      #   Update the pricing mode. Omit to leave unchanged; set to null to clear (which
      #   archives all active localized rules for this product). Changing to a different
      #   non-null mode also archives any rules whose mode doesn't match the new mode.
      #
      #   @return [Symbol, Dodopayments::Models::Products::PricingMode, nil]
      optional :pricing_mode, enum: -> { Dodopayments::Products::PricingMode }, nil?: true

      # @!attribute receipt_note
      #   The note that the receipt email and the receipt PDF of a purchase show for this
      #   product, 1 to 1000 characters, not only white space. Send `null` to remove the
      #   note. Omit the field to keep the note.
      #
      #   @return [String, nil]
      optional :receipt_note, String, nil?: true

      # @!attribute tax_category
      #   Tax category of the product.
      #
      #   @return [Symbol, Dodopayments::Models::TaxCategory, nil]
      optional :tax_category, enum: -> { Dodopayments::TaxCategory }, nil?: true

      # @!method initialize(id:, addons: nil, brand_id: nil, credit_entitlements: nil, description: nil, digital_product_delivery: nil, entitlements: nil, image_id: nil, license_key_activation_message: nil, license_key_activations_limit: nil, license_key_duration: nil, license_key_enabled: nil, metadata: nil, name: nil, price: nil, pricing_mode: nil, receipt_note: nil, tax_category: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::ProductUpdateParams} for more details.
      #
      #   @param id [String]
      #
      #   @param addons [Array<String>, nil] Available Addons for subscription products
      #
      #   @param brand_id [String, nil]
      #
      #   @param credit_entitlements [Array<Dodopayments::Models::AttachCreditEntitlement>, nil] Credit entitlements to update (replaces all existing when present)
      #
      #   @param description [String, nil] Description of the product, optional and must be at most 1000 characters.
      #
      #   @param digital_product_delivery [Dodopayments::Models::ProductUpdateParams::DigitalProductDelivery, nil] Choose how you would like you digital product delivered
      #
      #   @param entitlements [Array<Dodopayments::Models::AttachProductEntitlement>, nil] Entitlements to attach (replaces all existing when present)
      #
      #   @param image_id [String, nil] Product image id after its uploaded to S3
      #
      #   @param license_key_activation_message [String, nil] Message sent to the customer upon license key activation.
      #
      #   @param license_key_activations_limit [Integer, nil] Limit for the number of activations for the license key.
      #
      #   @param license_key_duration [Dodopayments::Models::LicenseKeyDuration, nil] Duration of the license key if enabled.
      #
      #   @param license_key_enabled [Boolean, nil] Whether the product requires a license key.
      #
      #   @param metadata [Hash{Symbol=>String, Float, Boolean}, nil] Additional metadata for the product
      #
      #   @param name [String, nil] Name of the product, optional and must be at most 100 characters.
      #
      #   @param price [Dodopayments::Models::Price::OneTimePrice, Dodopayments::Models::Price::RecurringPrice, Dodopayments::Models::Price::UsageBasedPrice, nil] Price details of the product.
      #
      #   @param pricing_mode [Symbol, Dodopayments::Models::Products::PricingMode, nil] Update the pricing mode. Omit to leave unchanged; set to null to clear
      #
      #   @param receipt_note [String, nil] The note that the receipt email and the receipt PDF of a purchase show for this
      #
      #   @param tax_category [Symbol, Dodopayments::Models::TaxCategory, nil] Tax category of the product.
      #
      #   @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}]

      class DigitalProductDelivery < Dodopayments::Internal::Type::BaseModel
        # @!attribute external_url
        #   External URL to digital product
        #
        #   @return [String, nil]
        optional :external_url, String, nil?: true

        # @!attribute files
        #   Uploaded files ids of digital product
        #
        #   @return [Array<String>, nil]
        optional :files, Dodopayments::Internal::Type::ArrayOf[String], nil?: true

        # @!attribute instructions
        #   Instructions to download and use the digital product
        #
        #   @return [String, nil]
        optional :instructions, String, nil?: true

        # @!method initialize(external_url: nil, files: nil, instructions: nil)
        #   Choose how you would like you digital product delivered
        #
        #   deprecated: use entitlements instead
        #
        #   @param external_url [String, nil] External URL to digital product
        #
        #   @param files [Array<String>, nil] Uploaded files ids of digital product
        #
        #   @param instructions [String, nil] Instructions to download and use the digital product
      end
    end
  end
end

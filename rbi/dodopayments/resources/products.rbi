# typed: strong

module Dodopayments
  module Resources
    class Products
      sig { returns(Dodopayments::Resources::Products::Translations) }
      attr_reader :translations

      sig { returns(Dodopayments::Resources::Products::Images) }
      attr_reader :images

      sig { returns(Dodopayments::Resources::Products::ShortLinks) }
      attr_reader :short_links

      sig { returns(Dodopayments::Resources::Products::LocalizedPrices) }
      attr_reader :localized_prices

      sig do
        params(
          name: String,
          price:
            T.any(
              Dodopayments::Price::OneTimePrice::OrHash,
              Dodopayments::Price::RecurringPrice::OrHash,
              Dodopayments::Price::UsageBasedPrice::OrHash
            ),
          tax_category: Dodopayments::TaxCategory::OrSymbol,
          addons: T.nilable(T::Array[String]),
          brand_id: T.nilable(String),
          credit_entitlements:
            T.nilable(T::Array[Dodopayments::AttachCreditEntitlement::OrHash]),
          description: T.nilable(String),
          digital_product_delivery:
            T.nilable(
              Dodopayments::ProductCreateParams::DigitalProductDelivery::OrHash
            ),
          entitlements:
            T.nilable(T::Array[Dodopayments::AttachProductEntitlement::OrHash]),
          license_key_activation_message: T.nilable(String),
          license_key_activations_limit: T.nilable(Integer),
          license_key_duration:
            T.nilable(Dodopayments::LicenseKeyDuration::OrHash),
          license_key_enabled: T.nilable(T::Boolean),
          metadata: T::Hash[Symbol, Dodopayments::MetadataItem::Variants],
          pricing_mode:
            T.nilable(Dodopayments::Products::PricingMode::OrSymbol),
          receipt_note: T.nilable(String),
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::Product)
      end
      def create(
        # Name of the product
        name:,
        # Price configuration for the product
        price:,
        # Tax category applied to this product
        tax_category:,
        # Addons available for subscription product
        addons: nil,
        # Brand id for the product, if not provided will default to primary brand
        brand_id: nil,
        # Optional credit entitlements to attach (max 5)
        credit_entitlements: nil,
        # Optional description of the product
        description: nil,
        # Choose how you would like you digital product delivered
        #
        # deprecated: use entitlements instead
        digital_product_delivery: nil,
        # Optional entitlements to attach to this product (max 50)
        entitlements: nil,
        # Optional message displayed during license key activation
        #
        # deprecated: use entitlements instead. Ignored when a `license_key` entitlement
        # is attached via the `entitlements` field.
        license_key_activation_message: nil,
        # The number of times the license key can be activated. Must be 0 or greater
        #
        # deprecated: use entitlements instead. Ignored when a `license_key` entitlement
        # is attached via the `entitlements` field.
        license_key_activations_limit: nil,
        # Duration configuration for the license key. Set to null if you don't want the
        # license key to expire. For subscriptions, the lifetime of the license key is
        # tied to the subscription period
        #
        # deprecated: use entitlements instead. Ignored when a `license_key` entitlement
        # is attached via the `entitlements` field.
        license_key_duration: nil,
        # When true, generates and sends a license key to your customer. Defaults to false
        #
        # deprecated: use entitlements instead. If a `license_key` entitlement is also
        # attached via the `entitlements` field, the `license_key_*` config fields below
        # are ignored — the attached entitlement's config is the source of truth.
        license_key_enabled: nil,
        # Additional metadata for the product
        metadata: nil,
        # Pricing mode for localized pricing. When set, rules from
        # /products/{id}/localized-prices apply at checkout. NULL means base-only
        # (existing behavior).
        pricing_mode: nil,
        # The note that the receipt email and the receipt PDF of a purchase show for this
        # product, 1 to 1000 characters, not only white space.
        receipt_note: nil,
        request_options: {}
      )
      end

      sig do
        params(
          id: String,
          locale: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::Product)
      end
      def retrieve(
        # Product Id
        id,
        # Shows the translated name, description and unit of the catalog entities in this
        # locale. The value must be a code from `GET /locales`, for example `fr`. A field
        # with no translation, an unknown code, or no code shows the base text.
        #
        # Do not send a text from a localized response back in a create or update request.
        # The base text then changes to the translated text.
        locale: nil,
        request_options: {}
      )
      end

      sig do
        params(
          id: String,
          addons: T.nilable(T::Array[String]),
          brand_id: T.nilable(String),
          credit_entitlements:
            T.nilable(T::Array[Dodopayments::AttachCreditEntitlement::OrHash]),
          description: T.nilable(String),
          digital_product_delivery:
            T.nilable(
              Dodopayments::ProductUpdateParams::DigitalProductDelivery::OrHash
            ),
          entitlements:
            T.nilable(T::Array[Dodopayments::AttachProductEntitlement::OrHash]),
          image_id: T.nilable(String),
          license_key_activation_message: T.nilable(String),
          license_key_activations_limit: T.nilable(Integer),
          license_key_duration:
            T.nilable(Dodopayments::LicenseKeyDuration::OrHash),
          license_key_enabled: T.nilable(T::Boolean),
          metadata:
            T.nilable(T::Hash[Symbol, Dodopayments::MetadataItem::Variants]),
          name: T.nilable(String),
          price:
            T.nilable(
              T.any(
                Dodopayments::Price::OneTimePrice::OrHash,
                Dodopayments::Price::RecurringPrice::OrHash,
                Dodopayments::Price::UsageBasedPrice::OrHash
              )
            ),
          pricing_mode:
            T.nilable(Dodopayments::Products::PricingMode::OrSymbol),
          receipt_note: T.nilable(String),
          tax_category: T.nilable(Dodopayments::TaxCategory::OrSymbol),
          request_options: Dodopayments::RequestOptions::OrHash
        ).void
      end
      def update(
        # Product Id
        id,
        # Available Addons for subscription products
        addons: nil,
        brand_id: nil,
        # Credit entitlements to update (replaces all existing when present) Send empty
        # array to remove all, omit field to leave unchanged
        credit_entitlements: nil,
        # Description of the product, optional and must be at most 1000 characters.
        description: nil,
        # Choose how you would like you digital product delivered
        #
        # deprecated: use entitlements instead
        digital_product_delivery: nil,
        # Entitlements to attach (replaces all existing when present) Send empty array to
        # remove all, omit field to leave unchanged
        entitlements: nil,
        # Product image id after its uploaded to S3
        image_id: nil,
        # Message sent to the customer upon license key activation.
        #
        # Only applicable if `license_key_enabled` is `true`. This message contains
        # instructions for activating the license key.
        #
        # deprecated: use entitlements instead
        license_key_activation_message: nil,
        # Limit for the number of activations for the license key.
        #
        # Only applicable if `license_key_enabled` is `true`. Represents the maximum
        # number of times the license key can be activated.
        #
        # deprecated: use entitlements instead
        license_key_activations_limit: nil,
        # Duration of the license key if enabled.
        #
        # Only applicable if `license_key_enabled` is `true`. Represents the duration in
        # days for which the license key is valid.
        #
        # deprecated: use entitlements instead
        license_key_duration: nil,
        # Whether the product requires a license key.
        #
        # If `true`, additional fields related to license key (duration, activations
        # limit, activation message) become applicable.
        #
        # deprecated: use entitlements instead
        license_key_enabled: nil,
        # Additional metadata for the product
        metadata: nil,
        # Name of the product, optional and must be at most 100 characters.
        name: nil,
        # Price details of the product.
        price: nil,
        # Update the pricing mode. Omit to leave unchanged; set to null to clear (which
        # archives all active localized rules for this product). Changing to a different
        # non-null mode also archives any rules whose mode doesn't match the new mode.
        pricing_mode: nil,
        # The note that the receipt email and the receipt PDF of a purchase show for this
        # product, 1 to 1000 characters, not only white space. Send `null` to remove the
        # note. Omit the field to keep the note.
        receipt_note: nil,
        # Tax category of the product.
        tax_category: nil,
        request_options: {}
      )
      end

      sig do
        params(
          archived: T::Boolean,
          brand_id: String,
          locale: String,
          page_number: Integer,
          page_size: Integer,
          recurring: T::Boolean,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(
          Dodopayments::Internal::DefaultPageNumberPagination[
            Dodopayments::Models::ProductListResponse
          ]
        )
      end
      def list(
        # List archived products
        archived: nil,
        # filter by Brand id
        brand_id: nil,
        # Shows the translated name, description and unit of the catalog entities in this
        # locale. The value must be a code from `GET /locales`, for example `fr`. A field
        # with no translation, an unknown code, or no code shows the base text.
        #
        # Do not send a text from a localized response back in a create or update request.
        # The base text then changes to the translated text.
        locale: nil,
        # Page number default is 0
        page_number: nil,
        # Page size default is 10 max is 100
        page_size: nil,
        # Filter products by pricing type:
        #
        # - `true`: Show only recurring pricing products (e.g. subscriptions)
        # - `false`: Show only one-time price products
        # - `null` or absent: Show both types of products
        recurring: nil,
        request_options: {}
      )
      end

      sig do
        params(
          id: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).void
      end
      def archive(
        # Product Id
        id,
        request_options: {}
      )
      end

      sig do
        params(
          id: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).void
      end
      def unarchive(
        # Product Id
        id,
        request_options: {}
      )
      end

      sig do
        params(
          id: String,
          file_name: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::Models::ProductUpdateFilesResponse)
      end
      def update_files(
        # Product Id
        id,
        file_name:,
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

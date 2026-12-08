# frozen_string_literal: true

module Dodopayments
  module Resources
    class Products
      # @return [Dodopayments::Resources::Products::Translations]
      attr_reader :translations

      # @return [Dodopayments::Resources::Products::Images]
      attr_reader :images

      # @return [Dodopayments::Resources::Products::ShortLinks]
      attr_reader :short_links

      # @return [Dodopayments::Resources::Products::LocalizedPrices]
      attr_reader :localized_prices

      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::ProductCreateParams} for more details.
      #
      # @overload create(name:, price:, tax_category:, addons: nil, brand_id: nil, credit_entitlements: nil, description: nil, digital_product_delivery: nil, entitlements: nil, license_key_activation_message: nil, license_key_activations_limit: nil, license_key_duration: nil, license_key_enabled: nil, metadata: nil, pricing_mode: nil, receipt_note: nil, request_options: {})
      #
      # @param name [String] Name of the product
      #
      # @param price [Dodopayments::Models::Price::OneTimePrice, Dodopayments::Models::Price::RecurringPrice, Dodopayments::Models::Price::UsageBasedPrice] Price configuration for the product
      #
      # @param tax_category [Symbol, Dodopayments::Models::TaxCategory] Tax category applied to this product
      #
      # @param addons [Array<String>, nil] Addons available for subscription product
      #
      # @param brand_id [String, nil] Brand id for the product, if not provided will default to primary brand
      #
      # @param credit_entitlements [Array<Dodopayments::Models::AttachCreditEntitlement>, nil] Optional credit entitlements to attach (max 5)
      #
      # @param description [String, nil] Optional description of the product
      #
      # @param digital_product_delivery [Dodopayments::Models::ProductCreateParams::DigitalProductDelivery, nil] Choose how you would like you digital product delivered
      #
      # @param entitlements [Array<Dodopayments::Models::AttachProductEntitlement>, nil] Optional entitlements to attach to this product (max 50)
      #
      # @param license_key_activation_message [String, nil] Optional message displayed during license key activation
      #
      # @param license_key_activations_limit [Integer, nil] The number of times the license key can be activated.
      #
      # @param license_key_duration [Dodopayments::Models::LicenseKeyDuration, nil] Duration configuration for the license key.
      #
      # @param license_key_enabled [Boolean, nil] When true, generates and sends a license key to your customer.
      #
      # @param metadata [Hash{Symbol=>String, Float, Boolean}] Additional metadata for the product
      #
      # @param pricing_mode [Symbol, Dodopayments::Models::Products::PricingMode, nil] Pricing mode for localized pricing. When set, rules from
      #
      # @param receipt_note [String, nil] The note that the receipt email and the receipt PDF of a purchase show for this
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::Product]
      #
      # @see Dodopayments::Models::ProductCreateParams
      def create(params)
        parsed, options = Dodopayments::ProductCreateParams.dump_request(params)
        @client.request(
          method: :post,
          path: "products",
          body: parsed,
          model: Dodopayments::Product,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::ProductRetrieveParams} for more details.
      #
      # @overload retrieve(id, locale: nil, request_options: {})
      #
      # @param id [String] Product Id
      #
      # @param locale [String] Shows the translated name, description and unit of the catalog entities in this
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::Product]
      #
      # @see Dodopayments::Models::ProductRetrieveParams
      def retrieve(id, params = {})
        parsed, options = Dodopayments::ProductRetrieveParams.dump_request(params)
        query = Dodopayments::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: ["products/%1$s", id],
          query: query,
          model: Dodopayments::Product,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::ProductUpdateParams} for more details.
      #
      # @overload update(id, addons: nil, brand_id: nil, credit_entitlements: nil, description: nil, digital_product_delivery: nil, entitlements: nil, image_id: nil, license_key_activation_message: nil, license_key_activations_limit: nil, license_key_duration: nil, license_key_enabled: nil, metadata: nil, name: nil, price: nil, pricing_mode: nil, receipt_note: nil, tax_category: nil, request_options: {})
      #
      # @param id [String] Product Id
      #
      # @param addons [Array<String>, nil] Available Addons for subscription products
      #
      # @param brand_id [String, nil]
      #
      # @param credit_entitlements [Array<Dodopayments::Models::AttachCreditEntitlement>, nil] Credit entitlements to update (replaces all existing when present)
      #
      # @param description [String, nil] Description of the product, optional and must be at most 1000 characters.
      #
      # @param digital_product_delivery [Dodopayments::Models::ProductUpdateParams::DigitalProductDelivery, nil] Choose how you would like you digital product delivered
      #
      # @param entitlements [Array<Dodopayments::Models::AttachProductEntitlement>, nil] Entitlements to attach (replaces all existing when present)
      #
      # @param image_id [String, nil] Product image id after its uploaded to S3
      #
      # @param license_key_activation_message [String, nil] Message sent to the customer upon license key activation.
      #
      # @param license_key_activations_limit [Integer, nil] Limit for the number of activations for the license key.
      #
      # @param license_key_duration [Dodopayments::Models::LicenseKeyDuration, nil] Duration of the license key if enabled.
      #
      # @param license_key_enabled [Boolean, nil] Whether the product requires a license key.
      #
      # @param metadata [Hash{Symbol=>String, Float, Boolean}, nil] Additional metadata for the product
      #
      # @param name [String, nil] Name of the product, optional and must be at most 100 characters.
      #
      # @param price [Dodopayments::Models::Price::OneTimePrice, Dodopayments::Models::Price::RecurringPrice, Dodopayments::Models::Price::UsageBasedPrice, nil] Price details of the product.
      #
      # @param pricing_mode [Symbol, Dodopayments::Models::Products::PricingMode, nil] Update the pricing mode. Omit to leave unchanged; set to null to clear
      #
      # @param receipt_note [String, nil] The note that the receipt email and the receipt PDF of a purchase show for this
      #
      # @param tax_category [Symbol, Dodopayments::Models::TaxCategory, nil] Tax category of the product.
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [nil]
      #
      # @see Dodopayments::Models::ProductUpdateParams
      def update(id, params = {})
        parsed, options = Dodopayments::ProductUpdateParams.dump_request(params)
        @client.request(
          method: :patch,
          path: ["products/%1$s", id],
          body: parsed,
          model: NilClass,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::ProductListParams} for more details.
      #
      # @overload list(archived: nil, brand_id: nil, locale: nil, page_number: nil, page_size: nil, recurring: nil, request_options: {})
      #
      # @param archived [Boolean] List archived products
      #
      # @param brand_id [String] filter by Brand id
      #
      # @param locale [String] Shows the translated name, description and unit of the catalog entities in this
      #
      # @param page_number [Integer] Page number default is 0
      #
      # @param page_size [Integer] Page size default is 10 max is 100
      #
      # @param recurring [Boolean] Filter products by pricing type:
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Internal::DefaultPageNumberPagination<Dodopayments::Models::ProductListResponse>]
      #
      # @see Dodopayments::Models::ProductListParams
      def list(params = {})
        parsed, options = Dodopayments::ProductListParams.dump_request(params)
        query = Dodopayments::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "products",
          query: query,
          page: Dodopayments::Internal::DefaultPageNumberPagination,
          model: Dodopayments::Models::ProductListResponse,
          options: options
        )
      end

      # @overload archive(id, request_options: {})
      #
      # @param id [String] Product Id
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [nil]
      #
      # @see Dodopayments::Models::ProductArchiveParams
      def archive(id, params = {})
        @client.request(
          method: :delete,
          path: ["products/%1$s", id],
          model: NilClass,
          options: params[:request_options]
        )
      end

      # @overload unarchive(id, request_options: {})
      #
      # @param id [String] Product Id
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [nil]
      #
      # @see Dodopayments::Models::ProductUnarchiveParams
      def unarchive(id, params = {})
        @client.request(
          method: :post,
          path: ["products/%1$s/unarchive", id],
          model: NilClass,
          options: params[:request_options]
        )
      end

      # @overload update_files(id, file_name:, request_options: {})
      #
      # @param id [String] Product Id
      #
      # @param file_name [String]
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::ProductUpdateFilesResponse]
      #
      # @see Dodopayments::Models::ProductUpdateFilesParams
      def update_files(id, params)
        parsed, options = Dodopayments::ProductUpdateFilesParams.dump_request(params)
        @client.request(
          method: :put,
          path: ["products/%1$s/files", id],
          body: parsed,
          model: Dodopayments::Models::ProductUpdateFilesResponse,
          options: options
        )
      end

      # @api private
      #
      # @param client [Dodopayments::Client]
      def initialize(client:)
        @client = client
        @translations = Dodopayments::Resources::Products::Translations.new(client: client)
        @images = Dodopayments::Resources::Products::Images.new(client: client)
        @short_links = Dodopayments::Resources::Products::ShortLinks.new(client: client)
        @localized_prices = Dodopayments::Resources::Products::LocalizedPrices.new(client: client)
      end
    end
  end
end

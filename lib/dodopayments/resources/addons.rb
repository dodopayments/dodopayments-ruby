# frozen_string_literal: true

module Dodopayments
  module Resources
    class Addons
      # @return [Dodopayments::Resources::Addons::Translations]
      attr_reader :translations

      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::AddonCreateParams} for more details.
      #
      # @overload create(currency:, name:, tax_category:, description: nil, max_quantity: nil, min_quantity: nil, price: nil, price_tiers: nil, pricing_model: nil, trial_billing: nil, request_options: {})
      #
      # @param currency [Symbol, Dodopayments::Models::Currency] The currency of the Addon
      #
      # @param name [String] Name of the Addon
      #
      # @param tax_category [Symbol, Dodopayments::Models::TaxCategory] Tax category applied to this Addon
      #
      # @param description [String, nil] Optional description of the Addon
      #
      # @param max_quantity [Integer, nil] The maximum quantity of the addon for each unit of the product. It must be equal
      #
      # @param min_quantity [Integer] The minimum quantity of the addon for each unit of the product. A value of 1 or
      #
      # @param price [Integer, nil] The unit price of a flat addon. It is necessary for the flat pricing model. For
      #
      # @param price_tiers [Array<Dodopayments::Models::AddonPriceTier>, nil] The tiers of a volume or a graduated addon: 2 to 20 tiers. The first tier starts
      #
      # @param pricing_model [Symbol, Dodopayments::Models::AddonPricingModel] The pricing model of the addon. The default is `flat`.
      #
      # @param trial_billing [Symbol, Dodopayments::Models::AddonTrialBilling] When the addon bills in a trial of its subscription. `at_trial_end` (the default
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::AddonResponse]
      #
      # @see Dodopayments::Models::AddonCreateParams
      def create(params)
        parsed, options = Dodopayments::AddonCreateParams.dump_request(params)
        @client.request(
          method: :post,
          path: "addons",
          body: parsed,
          model: Dodopayments::AddonResponse,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::AddonRetrieveParams} for more details.
      #
      # @overload retrieve(id, locale: nil, request_options: {})
      #
      # @param id [String] Addon Id
      #
      # @param locale [String] Shows the translated name, description and unit of the catalog entities in this
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::AddonResponse]
      #
      # @see Dodopayments::Models::AddonRetrieveParams
      def retrieve(id, params = {})
        parsed, options = Dodopayments::AddonRetrieveParams.dump_request(params)
        query = Dodopayments::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: ["addons/%1$s", id],
          query: query,
          model: Dodopayments::AddonResponse,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::AddonUpdateParams} for more details.
      #
      # @overload update(id, currency: nil, description: nil, image_id: nil, max_quantity: nil, min_quantity: nil, name: nil, price: nil, price_tiers: nil, pricing_model: nil, tax_category: nil, trial_billing: nil, request_options: {})
      #
      # @param id [String] Addon Id
      #
      # @param currency [Symbol, Dodopayments::Models::Currency, nil] The currency of the Addon
      #
      # @param description [String, nil] Description of the Addon, optional and must be at most 1000 characters.
      #
      # @param image_id [String, nil] Addon image id after its uploaded to S3.
      #
      # @param max_quantity [Integer, nil] The maximum quantity of the addon for each unit of the product.
      #
      # @param min_quantity [Integer, nil] The minimum quantity of the addon for each unit of the product. A value of 1 or
      #
      # @param name [String, nil] Name of the Addon, optional and must be at most 100 characters.
      #
      # @param price [Integer, nil] The unit price of a flat addon. For the volume and graduated pricing models, the
      #
      # @param price_tiers [Array<Dodopayments::Models::AddonPriceTier>, nil] The tiers of a volume or a graduated addon. Omit them to keep the current tiers.
      #
      # @param pricing_model [Symbol, Dodopayments::Models::AddonPricingModel, nil] The pricing model of the addon. Omit it to keep the current model. A change appl
      #
      # @param tax_category [Symbol, Dodopayments::Models::TaxCategory, nil] Tax category of the Addon.
      #
      # @param trial_billing [Symbol, Dodopayments::Models::AddonTrialBilling, nil] When the addon bills in a trial of its subscription. Omit it to keep the current
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::AddonResponse]
      #
      # @see Dodopayments::Models::AddonUpdateParams
      def update(id, params = {})
        parsed, options = Dodopayments::AddonUpdateParams.dump_request(params)
        @client.request(
          method: :patch,
          path: ["addons/%1$s", id],
          body: parsed,
          model: Dodopayments::AddonResponse,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::AddonListParams} for more details.
      #
      # @overload list(archived: nil, locale: nil, page_number: nil, page_size: nil, request_options: {})
      #
      # @param archived [Boolean] List archived addons. The default is false.
      #
      # @param locale [String] Shows the translated name, description and unit of the catalog entities in this
      #
      # @param page_number [Integer] Page number default is 0
      #
      # @param page_size [Integer] Page size default is 10 max is 100
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Internal::DefaultPageNumberPagination<Dodopayments::Models::AddonResponse>]
      #
      # @see Dodopayments::Models::AddonListParams
      def list(params = {})
        parsed, options = Dodopayments::AddonListParams.dump_request(params)
        query = Dodopayments::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "addons",
          query: query,
          page: Dodopayments::Internal::DefaultPageNumberPagination,
          model: Dodopayments::AddonResponse,
          options: options
        )
      end

      # @overload delete(id, request_options: {})
      #
      # @param id [String] Addon Id
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [nil]
      #
      # @see Dodopayments::Models::AddonDeleteParams
      def delete(id, params = {})
        @client.request(
          method: :delete,
          path: ["addons/%1$s", id],
          model: NilClass,
          options: params[:request_options]
        )
      end

      # @overload unarchive(id, request_options: {})
      #
      # @param id [String] Addon Id
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [nil]
      #
      # @see Dodopayments::Models::AddonUnarchiveParams
      def unarchive(id, params = {})
        @client.request(
          method: :post,
          path: ["addons/%1$s/unarchive", id],
          model: NilClass,
          options: params[:request_options]
        )
      end

      # @overload update_images(id, request_options: {})
      #
      # @param id [String] Addon Id
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::AddonUpdateImagesResponse]
      #
      # @see Dodopayments::Models::AddonUpdateImagesParams
      def update_images(id, params = {})
        @client.request(
          method: :put,
          path: ["addons/%1$s/images", id],
          model: Dodopayments::Models::AddonUpdateImagesResponse,
          options: params[:request_options]
        )
      end

      # @api private
      #
      # @param client [Dodopayments::Client]
      def initialize(client:)
        @client = client
        @translations = Dodopayments::Resources::Addons::Translations.new(client: client)
      end
    end
  end
end

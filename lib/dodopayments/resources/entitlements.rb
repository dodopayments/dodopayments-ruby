# frozen_string_literal: true

module Dodopayments
  module Resources
    class Entitlements
      # @return [Dodopayments::Resources::Entitlements::Translations]
      attr_reader :translations

      # @return [Dodopayments::Resources::Entitlements::Files]
      attr_reader :files

      # @return [Dodopayments::Resources::Entitlements::Grants]
      attr_reader :grants

      # POST /entitlements
      #
      # @overload create(integration_config:, integration_type:, name:, description: nil, metadata: nil, request_options: {})
      #
      # @param integration_config [Dodopayments::Models::IntegrationConfig::FeatureFlagConfig, Dodopayments::Models::IntegrationConfig::GitHubConfig, Dodopayments::Models::IntegrationConfig::DiscordConfig, Dodopayments::Models::IntegrationConfig::TelegramConfig, Dodopayments::Models::IntegrationConfig::FigmaConfig, Dodopayments::Models::IntegrationConfig::FramerConfig, Dodopayments::Models::IntegrationConfig::NotionConfig, Dodopayments::Models::IntegrationConfig::DigitalFilesConfig, Dodopayments::Models::IntegrationConfig::LicenseKeyConfig] Platform-specific configuration (validated per integration_type)
      #
      # @param integration_type [Symbol, Dodopayments::Models::EntitlementIntegrationType] Which platform integration this entitlement uses
      #
      # @param name [String] Display name for this entitlement
      #
      # @param description [String, nil] Optional description
      #
      # @param metadata [Hash{Symbol=>String, Float, Boolean}] Additional metadata for the entitlement
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::Entitlement]
      #
      # @see Dodopayments::Models::EntitlementCreateParams
      def create(params)
        parsed, options = Dodopayments::EntitlementCreateParams.dump_request(params)
        @client.request(
          method: :post,
          path: "entitlements",
          body: parsed,
          model: Dodopayments::Entitlement,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::EntitlementRetrieveParams} for more details.
      #
      # GET /entitlements/{id}
      #
      # @overload retrieve(id, locale: nil, request_options: {})
      #
      # @param id [String] Entitlement ID
      #
      # @param locale [String] Shows the translated name, description and unit of the catalog entities in this
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::Entitlement]
      #
      # @see Dodopayments::Models::EntitlementRetrieveParams
      def retrieve(id, params = {})
        parsed, options = Dodopayments::EntitlementRetrieveParams.dump_request(params)
        query = Dodopayments::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: ["entitlements/%1$s", id],
          query: query,
          model: Dodopayments::Entitlement,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::EntitlementUpdateParams} for more details.
      #
      # PATCH /entitlements/{id}
      #
      # @overload update(id, description: nil, integration_config: nil, metadata: nil, name: nil, request_options: {})
      #
      # @param id [String] Entitlement ID
      #
      # @param description [String, nil] Send `null` to clear the description. Leave the field out to keep it.
      #
      # @param integration_config [Dodopayments::Models::IntegrationConfig::FeatureFlagConfig, Dodopayments::Models::IntegrationConfig::GitHubConfig, Dodopayments::Models::IntegrationConfig::DiscordConfig, Dodopayments::Models::IntegrationConfig::TelegramConfig, Dodopayments::Models::IntegrationConfig::FigmaConfig, Dodopayments::Models::IntegrationConfig::FramerConfig, Dodopayments::Models::IntegrationConfig::NotionConfig, Dodopayments::Models::IntegrationConfig::DigitalFilesConfig, Dodopayments::Models::IntegrationConfig::LicenseKeyConfig, nil] Integration-specific configuration supplied when creating or updating
      #
      # @param metadata [Hash{Symbol=>String, Float, Boolean}, nil] Arbitrary key-value metadata. Values can be string, integer, number, or boolean.
      #
      # @param name [String, nil]
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::Entitlement]
      #
      # @see Dodopayments::Models::EntitlementUpdateParams
      def update(id, params = {})
        parsed, options = Dodopayments::EntitlementUpdateParams.dump_request(params)
        @client.request(
          method: :patch,
          path: ["entitlements/%1$s", id],
          body: parsed,
          model: Dodopayments::Entitlement,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::EntitlementListParams} for more details.
      #
      # GET /entitlements
      #
      # @overload list(integration_type: nil, locale: nil, page_number: nil, page_size: nil, request_options: {})
      #
      # @param integration_type [Symbol, Dodopayments::Models::EntitlementListParams::IntegrationType] Filter by integration type
      #
      # @param locale [String] Shows the translated name, description and unit of the catalog entities in this
      #
      # @param page_number [Integer] Page number (default 0)
      #
      # @param page_size [Integer] Page size (default 10, max 100)
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Internal::DefaultPageNumberPagination<Dodopayments::Models::Entitlement>]
      #
      # @see Dodopayments::Models::EntitlementListParams
      def list(params = {})
        parsed, options = Dodopayments::EntitlementListParams.dump_request(params)
        query = Dodopayments::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "entitlements",
          query: query,
          page: Dodopayments::Internal::DefaultPageNumberPagination,
          model: Dodopayments::Entitlement,
          options: options
        )
      end

      # DELETE /entitlements/{id} (soft-delete)
      #
      # @overload delete(id, request_options: {})
      #
      # @param id [String] Entitlement ID
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [nil]
      #
      # @see Dodopayments::Models::EntitlementDeleteParams
      def delete(id, params = {})
        @client.request(
          method: :delete,
          path: ["entitlements/%1$s", id],
          model: NilClass,
          options: params[:request_options]
        )
      end

      # @api private
      #
      # @param client [Dodopayments::Client]
      def initialize(client:)
        @client = client
        @translations = Dodopayments::Resources::Entitlements::Translations.new(client: client)
        @files = Dodopayments::Resources::Entitlements::Files.new(client: client)
        @grants = Dodopayments::Resources::Entitlements::Grants.new(client: client)
      end
    end
  end
end

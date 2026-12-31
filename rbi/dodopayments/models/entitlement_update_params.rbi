# typed: strong

module Dodopayments
  module Models
    class EntitlementUpdateParams < Dodopayments::Internal::Type::BaseModel
      extend Dodopayments::Internal::Type::RequestParameters::Converter
      include Dodopayments::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::EntitlementUpdateParams,
            Dodopayments::Internal::AnyHash
          )
        end

      sig { returns(String) }
      attr_accessor :id

      # Send `null` to clear the description. Leave the field out to keep it.
      sig { returns(T.nilable(String)) }
      attr_accessor :description

      # Integration-specific configuration supplied when creating or updating an
      # entitlement. The shape required matches the entitlement's `integration_type`.
      #
      # Untagged enum: variants are matched in order. `FeatureFlag` must precede
      # `LicenseKey`, whose fields are all optional and would otherwise match a
      # `feature_flag` config.
      sig do
        returns(
          T.nilable(
            T.any(
              Dodopayments::IntegrationConfig::FeatureFlagConfig,
              Dodopayments::IntegrationConfig::GitHubConfig,
              Dodopayments::IntegrationConfig::DiscordConfig,
              Dodopayments::IntegrationConfig::TelegramConfig,
              Dodopayments::IntegrationConfig::FigmaConfig,
              Dodopayments::IntegrationConfig::FramerConfig,
              Dodopayments::IntegrationConfig::NotionConfig,
              Dodopayments::IntegrationConfig::DigitalFilesConfig,
              Dodopayments::IntegrationConfig::LicenseKeyConfig
            )
          )
        )
      end
      attr_accessor :integration_config

      # Arbitrary key-value metadata. Values can be string, integer, number, or boolean.
      sig do
        returns(
          T.nilable(T::Hash[Symbol, Dodopayments::MetadataItem::Variants])
        )
      end
      attr_accessor :metadata

      sig { returns(T.nilable(String)) }
      attr_accessor :name

      sig do
        params(
          id: String,
          description: T.nilable(String),
          integration_config:
            T.nilable(
              T.any(
                Dodopayments::IntegrationConfig::FeatureFlagConfig::OrHash,
                Dodopayments::IntegrationConfig::GitHubConfig::OrHash,
                Dodopayments::IntegrationConfig::DiscordConfig::OrHash,
                Dodopayments::IntegrationConfig::TelegramConfig::OrHash,
                Dodopayments::IntegrationConfig::FigmaConfig::OrHash,
                Dodopayments::IntegrationConfig::FramerConfig::OrHash,
                Dodopayments::IntegrationConfig::NotionConfig::OrHash,
                Dodopayments::IntegrationConfig::DigitalFilesConfig::OrHash,
                Dodopayments::IntegrationConfig::LicenseKeyConfig::OrHash
              )
            ),
          metadata:
            T.nilable(T::Hash[Symbol, Dodopayments::MetadataItem::Variants]),
          name: T.nilable(String),
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        id:,
        # Send `null` to clear the description. Leave the field out to keep it.
        description: nil,
        # Integration-specific configuration supplied when creating or updating an
        # entitlement. The shape required matches the entitlement's `integration_type`.
        #
        # Untagged enum: variants are matched in order. `FeatureFlag` must precede
        # `LicenseKey`, whose fields are all optional and would otherwise match a
        # `feature_flag` config.
        integration_config: nil,
        # Arbitrary key-value metadata. Values can be string, integer, number, or boolean.
        metadata: nil,
        name: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            id: String,
            description: T.nilable(String),
            integration_config:
              T.nilable(
                T.any(
                  Dodopayments::IntegrationConfig::FeatureFlagConfig,
                  Dodopayments::IntegrationConfig::GitHubConfig,
                  Dodopayments::IntegrationConfig::DiscordConfig,
                  Dodopayments::IntegrationConfig::TelegramConfig,
                  Dodopayments::IntegrationConfig::FigmaConfig,
                  Dodopayments::IntegrationConfig::FramerConfig,
                  Dodopayments::IntegrationConfig::NotionConfig,
                  Dodopayments::IntegrationConfig::DigitalFilesConfig,
                  Dodopayments::IntegrationConfig::LicenseKeyConfig
                )
              ),
            metadata:
              T.nilable(T::Hash[Symbol, Dodopayments::MetadataItem::Variants]),
            name: T.nilable(String),
            request_options: Dodopayments::RequestOptions
          }
        )
      end
      def to_hash
      end
    end
  end
end

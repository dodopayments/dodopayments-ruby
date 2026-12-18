# typed: strong

module Dodopayments
  module Models
    class AddonUpdateParams < Dodopayments::Internal::Type::BaseModel
      extend Dodopayments::Internal::Type::RequestParameters::Converter
      include Dodopayments::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::AddonUpdateParams,
            Dodopayments::Internal::AnyHash
          )
        end

      sig { returns(String) }
      attr_accessor :id

      # The currency of the Addon
      sig { returns(T.nilable(Dodopayments::Currency::OrSymbol)) }
      attr_accessor :currency

      # Description of the Addon, optional and must be at most 1000 characters.
      sig { returns(T.nilable(String)) }
      attr_accessor :description

      # Addon image id after its uploaded to S3. Pass `null` to remove the existing
      # image, omit to keep it unchanged.
      sig { returns(T.nilable(String)) }
      attr_accessor :image_id

      # The maximum quantity of the addon for each unit of the product. Pass `null` to
      # remove the limit, omit to keep it unchanged. Current subscriptions do not
      # change.
      sig { returns(T.nilable(Integer)) }
      attr_accessor :max_quantity

      # The minimum quantity of the addon for each unit of the product. A value of 1 or
      # more makes the addon required. Omit it to keep the current value. Current
      # subscriptions do not change.
      sig { returns(T.nilable(Integer)) }
      attr_accessor :min_quantity

      # Name of the Addon, optional and must be at most 100 characters.
      sig { returns(T.nilable(String)) }
      attr_accessor :name

      # The unit price of a flat addon. For the volume and graduated pricing models, the
      # server stores the first tier price.
      sig { returns(T.nilable(Integer)) }
      attr_accessor :price

      # The tiers of a volume or a graduated addon. Omit them to keep the current tiers.
      # A change to the flat pricing model removes the tiers.
      sig { returns(T.nilable(T::Array[Dodopayments::AddonPriceTier])) }
      attr_accessor :price_tiers

      # The pricing model of the addon. Omit it to keep the current model. A change
      # applies to new carts and later changes, not to renewals.
      sig { returns(T.nilable(Dodopayments::AddonPricingModel::OrSymbol)) }
      attr_accessor :pricing_model

      # Tax category of the Addon.
      sig { returns(T.nilable(Dodopayments::TaxCategory::OrSymbol)) }
      attr_accessor :tax_category

      # When the addon bills in a trial of its subscription. Omit it to keep the current
      # value. A change applies to new signups and later changes, not to complete
      # charges.
      sig { returns(T.nilable(Dodopayments::AddonTrialBilling::OrSymbol)) }
      attr_accessor :trial_billing

      sig do
        params(
          id: String,
          currency: T.nilable(Dodopayments::Currency::OrSymbol),
          description: T.nilable(String),
          image_id: T.nilable(String),
          max_quantity: T.nilable(Integer),
          min_quantity: T.nilable(Integer),
          name: T.nilable(String),
          price: T.nilable(Integer),
          price_tiers:
            T.nilable(T::Array[Dodopayments::AddonPriceTier::OrHash]),
          pricing_model: T.nilable(Dodopayments::AddonPricingModel::OrSymbol),
          tax_category: T.nilable(Dodopayments::TaxCategory::OrSymbol),
          trial_billing: T.nilable(Dodopayments::AddonTrialBilling::OrSymbol),
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        id:,
        # The currency of the Addon
        currency: nil,
        # Description of the Addon, optional and must be at most 1000 characters.
        description: nil,
        # Addon image id after its uploaded to S3. Pass `null` to remove the existing
        # image, omit to keep it unchanged.
        image_id: nil,
        # The maximum quantity of the addon for each unit of the product. Pass `null` to
        # remove the limit, omit to keep it unchanged. Current subscriptions do not
        # change.
        max_quantity: nil,
        # The minimum quantity of the addon for each unit of the product. A value of 1 or
        # more makes the addon required. Omit it to keep the current value. Current
        # subscriptions do not change.
        min_quantity: nil,
        # Name of the Addon, optional and must be at most 100 characters.
        name: nil,
        # The unit price of a flat addon. For the volume and graduated pricing models, the
        # server stores the first tier price.
        price: nil,
        # The tiers of a volume or a graduated addon. Omit them to keep the current tiers.
        # A change to the flat pricing model removes the tiers.
        price_tiers: nil,
        # The pricing model of the addon. Omit it to keep the current model. A change
        # applies to new carts and later changes, not to renewals.
        pricing_model: nil,
        # Tax category of the Addon.
        tax_category: nil,
        # When the addon bills in a trial of its subscription. Omit it to keep the current
        # value. A change applies to new signups and later changes, not to complete
        # charges.
        trial_billing: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            id: String,
            currency: T.nilable(Dodopayments::Currency::OrSymbol),
            description: T.nilable(String),
            image_id: T.nilable(String),
            max_quantity: T.nilable(Integer),
            min_quantity: T.nilable(Integer),
            name: T.nilable(String),
            price: T.nilable(Integer),
            price_tiers: T.nilable(T::Array[Dodopayments::AddonPriceTier]),
            pricing_model: T.nilable(Dodopayments::AddonPricingModel::OrSymbol),
            tax_category: T.nilable(Dodopayments::TaxCategory::OrSymbol),
            trial_billing: T.nilable(Dodopayments::AddonTrialBilling::OrSymbol),
            request_options: Dodopayments::RequestOptions
          }
        )
      end
      def to_hash
      end
    end
  end
end

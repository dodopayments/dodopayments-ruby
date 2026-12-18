# typed: strong

module Dodopayments
  module Models
    class AddonCreateParams < Dodopayments::Internal::Type::BaseModel
      extend Dodopayments::Internal::Type::RequestParameters::Converter
      include Dodopayments::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::AddonCreateParams,
            Dodopayments::Internal::AnyHash
          )
        end

      # The currency of the Addon
      sig { returns(Dodopayments::Currency::OrSymbol) }
      attr_accessor :currency

      # Name of the Addon
      sig { returns(String) }
      attr_accessor :name

      # Tax category applied to this Addon
      sig { returns(Dodopayments::TaxCategory::OrSymbol) }
      attr_accessor :tax_category

      # Optional description of the Addon
      sig { returns(T.nilable(String)) }
      attr_accessor :description

      # The maximum quantity of the addon for each unit of the product. It must be equal
      # to or more than `min_quantity`, and 1 or more. Omit it for no limit.
      sig { returns(T.nilable(Integer)) }
      attr_accessor :max_quantity

      # The minimum quantity of the addon for each unit of the product. A value of 1 or
      # more makes the addon required. The default is 0.
      sig { returns(T.nilable(Integer)) }
      attr_reader :min_quantity

      sig { params(min_quantity: Integer).void }
      attr_writer :min_quantity

      # The unit price of a flat addon. It is necessary for the flat pricing model. For
      # the volume and graduated pricing models, the server stores the first tier price.
      sig { returns(T.nilable(Integer)) }
      attr_accessor :price

      # The tiers of a volume or a graduated addon: 2 to 20 tiers. The first tier starts
      # at 1. Each next tier starts at the max of the previous tier plus 1. Only the
      # last tier has a null max. A volume tier needs a unit_price of 1 or more. A
      # graduated tier can have a unit_price of 0, but not all tiers.
      sig { returns(T.nilable(T::Array[Dodopayments::AddonPriceTier])) }
      attr_accessor :price_tiers

      # The pricing model of the addon. The default is `flat`.
      sig { returns(T.nilable(Dodopayments::AddonPricingModel::OrSymbol)) }
      attr_reader :pricing_model

      sig do
        params(pricing_model: Dodopayments::AddonPricingModel::OrSymbol).void
      end
      attr_writer :pricing_model

      # When the addon bills in a trial of its subscription. `at_trial_end` (the
      # default) bills it with the plan at the trial end. `upfront` charges it at signup
      # and at each change in the trial, for the time until the trial end.
      sig { returns(T.nilable(Dodopayments::AddonTrialBilling::OrSymbol)) }
      attr_reader :trial_billing

      sig do
        params(trial_billing: Dodopayments::AddonTrialBilling::OrSymbol).void
      end
      attr_writer :trial_billing

      sig do
        params(
          currency: Dodopayments::Currency::OrSymbol,
          name: String,
          tax_category: Dodopayments::TaxCategory::OrSymbol,
          description: T.nilable(String),
          max_quantity: T.nilable(Integer),
          min_quantity: Integer,
          price: T.nilable(Integer),
          price_tiers:
            T.nilable(T::Array[Dodopayments::AddonPriceTier::OrHash]),
          pricing_model: Dodopayments::AddonPricingModel::OrSymbol,
          trial_billing: Dodopayments::AddonTrialBilling::OrSymbol,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # The currency of the Addon
        currency:,
        # Name of the Addon
        name:,
        # Tax category applied to this Addon
        tax_category:,
        # Optional description of the Addon
        description: nil,
        # The maximum quantity of the addon for each unit of the product. It must be equal
        # to or more than `min_quantity`, and 1 or more. Omit it for no limit.
        max_quantity: nil,
        # The minimum quantity of the addon for each unit of the product. A value of 1 or
        # more makes the addon required. The default is 0.
        min_quantity: nil,
        # The unit price of a flat addon. It is necessary for the flat pricing model. For
        # the volume and graduated pricing models, the server stores the first tier price.
        price: nil,
        # The tiers of a volume or a graduated addon: 2 to 20 tiers. The first tier starts
        # at 1. Each next tier starts at the max of the previous tier plus 1. Only the
        # last tier has a null max. A volume tier needs a unit_price of 1 or more. A
        # graduated tier can have a unit_price of 0, but not all tiers.
        price_tiers: nil,
        # The pricing model of the addon. The default is `flat`.
        pricing_model: nil,
        # When the addon bills in a trial of its subscription. `at_trial_end` (the
        # default) bills it with the plan at the trial end. `upfront` charges it at signup
        # and at each change in the trial, for the time until the trial end.
        trial_billing: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            currency: Dodopayments::Currency::OrSymbol,
            name: String,
            tax_category: Dodopayments::TaxCategory::OrSymbol,
            description: T.nilable(String),
            max_quantity: T.nilable(Integer),
            min_quantity: Integer,
            price: T.nilable(Integer),
            price_tiers: T.nilable(T::Array[Dodopayments::AddonPriceTier]),
            pricing_model: Dodopayments::AddonPricingModel::OrSymbol,
            trial_billing: Dodopayments::AddonTrialBilling::OrSymbol,
            request_options: Dodopayments::RequestOptions
          }
        )
      end
      def to_hash
      end
    end
  end
end

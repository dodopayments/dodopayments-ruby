# frozen_string_literal: true

module Dodopayments
  module Models
    # @see Dodopayments::Resources::Addons#create
    class AddonCreateParams < Dodopayments::Internal::Type::BaseModel
      extend Dodopayments::Internal::Type::RequestParameters::Converter
      include Dodopayments::Internal::Type::RequestParameters

      # @!attribute currency
      #   The currency of the Addon
      #
      #   @return [Symbol, Dodopayments::Models::Currency]
      required :currency, enum: -> { Dodopayments::Currency }

      # @!attribute name
      #   Name of the Addon
      #
      #   @return [String]
      required :name, String

      # @!attribute tax_category
      #   Tax category applied to this Addon
      #
      #   @return [Symbol, Dodopayments::Models::TaxCategory]
      required :tax_category, enum: -> { Dodopayments::TaxCategory }

      # @!attribute description
      #   Optional description of the Addon
      #
      #   @return [String, nil]
      optional :description, String, nil?: true

      # @!attribute max_quantity
      #   The maximum quantity of the addon for each unit of the product. It must be equal
      #   to or more than `min_quantity`, and 1 or more. Omit it for no limit.
      #
      #   @return [Integer, nil]
      optional :max_quantity, Integer, nil?: true

      # @!attribute min_quantity
      #   The minimum quantity of the addon for each unit of the product. A value of 1 or
      #   more makes the addon required. The default is 0.
      #
      #   @return [Integer, nil]
      optional :min_quantity, Integer

      # @!attribute price
      #   The unit price of a flat addon. It is necessary for the flat pricing model. For
      #   the volume and graduated pricing models, the server stores the first tier price.
      #
      #   @return [Integer, nil]
      optional :price, Integer, nil?: true

      # @!attribute price_tiers
      #   The tiers of a volume or a graduated addon: 2 to 20 tiers. The first tier starts
      #   at 1. Each next tier starts at the max of the previous tier plus 1. Only the
      #   last tier has a null max. A volume tier needs a unit_price of 1 or more. A
      #   graduated tier can have a unit_price of 0, but not all tiers.
      #
      #   @return [Array<Dodopayments::Models::AddonPriceTier>, nil]
      optional :price_tiers,
               -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::AddonPriceTier] },
               nil?: true

      # @!attribute pricing_model
      #   The pricing model of the addon. The default is `flat`.
      #
      #   @return [Symbol, Dodopayments::Models::AddonPricingModel, nil]
      optional :pricing_model, enum: -> { Dodopayments::AddonPricingModel }

      # @!attribute trial_billing
      #   When the addon bills in a trial of its subscription. `at_trial_end` (the
      #   default) bills it with the plan at the trial end. `upfront` charges it at signup
      #   and at each change in the trial, for the time until the trial end.
      #
      #   @return [Symbol, Dodopayments::Models::AddonTrialBilling, nil]
      optional :trial_billing, enum: -> { Dodopayments::AddonTrialBilling }

      # @!method initialize(currency:, name:, tax_category:, description: nil, max_quantity: nil, min_quantity: nil, price: nil, price_tiers: nil, pricing_model: nil, trial_billing: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::AddonCreateParams} for more details.
      #
      #   @param currency [Symbol, Dodopayments::Models::Currency] The currency of the Addon
      #
      #   @param name [String] Name of the Addon
      #
      #   @param tax_category [Symbol, Dodopayments::Models::TaxCategory] Tax category applied to this Addon
      #
      #   @param description [String, nil] Optional description of the Addon
      #
      #   @param max_quantity [Integer, nil] The maximum quantity of the addon for each unit of the product. It must be equal
      #
      #   @param min_quantity [Integer] The minimum quantity of the addon for each unit of the product. A value of 1 or
      #
      #   @param price [Integer, nil] The unit price of a flat addon. It is necessary for the flat pricing model. For
      #
      #   @param price_tiers [Array<Dodopayments::Models::AddonPriceTier>, nil] The tiers of a volume or a graduated addon: 2 to 20 tiers. The first tier starts
      #
      #   @param pricing_model [Symbol, Dodopayments::Models::AddonPricingModel] The pricing model of the addon. The default is `flat`.
      #
      #   @param trial_billing [Symbol, Dodopayments::Models::AddonTrialBilling] When the addon bills in a trial of its subscription. `at_trial_end` (the default
      #
      #   @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end

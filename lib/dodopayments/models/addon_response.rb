# frozen_string_literal: true

module Dodopayments
  module Models
    # @see Dodopayments::Resources::Addons#create
    class AddonResponse < Dodopayments::Internal::Type::BaseModel
      # @!attribute id
      #   id of the Addon
      #
      #   @return [String]
      required :id, String

      # @!attribute business_id
      #   Unique identifier for the business to which the addon belongs.
      #
      #   @return [String]
      required :business_id, String

      # @!attribute created_at
      #   Created time
      #
      #   @return [Time]
      required :created_at, Time

      # @!attribute currency
      #   Currency of the Addon
      #
      #   @return [Symbol, Dodopayments::Models::Currency]
      required :currency, enum: -> { Dodopayments::Currency }

      # @!attribute min_quantity
      #   The minimum quantity of the addon for each unit of the product. A value of 1 or
      #   more makes the addon required.
      #
      #   @return [Integer]
      required :min_quantity, Integer

      # @!attribute name
      #   Name of the Addon
      #
      #   @return [String]
      required :name, String

      # @!attribute price
      #   The unit price of a flat addon. For the volume and graduated pricing models, the
      #   first tier price.
      #
      #   @return [Integer]
      required :price, Integer

      # @!attribute pricing_model
      #   The pricing model of the addon.
      #
      #   @return [Symbol, Dodopayments::Models::AddonPricingModel]
      required :pricing_model, enum: -> { Dodopayments::AddonPricingModel }

      # @!attribute tax_category
      #   Tax category applied to this Addon
      #
      #   @return [Symbol, Dodopayments::Models::TaxCategory]
      required :tax_category, enum: -> { Dodopayments::TaxCategory }

      # @!attribute trial_billing
      #   When the addon bills in a trial of its subscription.
      #
      #   @return [Symbol, Dodopayments::Models::AddonTrialBilling]
      required :trial_billing, enum: -> { Dodopayments::AddonTrialBilling }

      # @!attribute updated_at
      #   Updated time
      #
      #   @return [Time]
      required :updated_at, Time

      # @!attribute description
      #   Optional description of the Addon
      #
      #   @return [String, nil]
      optional :description, String, nil?: true

      # @!attribute image
      #   Image of the Addon
      #
      #   @return [String, nil]
      optional :image, String, nil?: true

      # @!attribute max_quantity
      #   The maximum quantity of the addon for each unit of the product. Null means no
      #   limit.
      #
      #   @return [Integer, nil]
      optional :max_quantity, Integer, nil?: true

      # @!attribute price_tiers
      #   The tiers of a volume or a graduated addon. Absent for a flat addon.
      #
      #   @return [Array<Dodopayments::Models::AddonPriceTier>, nil]
      optional :price_tiers,
               -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::AddonPriceTier] },
               nil?: true

      # @!method initialize(id:, business_id:, created_at:, currency:, min_quantity:, name:, price:, pricing_model:, tax_category:, trial_billing:, updated_at:, description: nil, image: nil, max_quantity: nil, price_tiers: nil)
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::AddonResponse} for more details.
      #
      #   @param id [String] id of the Addon
      #
      #   @param business_id [String] Unique identifier for the business to which the addon belongs.
      #
      #   @param created_at [Time] Created time
      #
      #   @param currency [Symbol, Dodopayments::Models::Currency] Currency of the Addon
      #
      #   @param min_quantity [Integer] The minimum quantity of the addon for each unit of the product. A value of 1 or
      #
      #   @param name [String] Name of the Addon
      #
      #   @param price [Integer] The unit price of a flat addon. For the volume and graduated pricing models, the
      #
      #   @param pricing_model [Symbol, Dodopayments::Models::AddonPricingModel] The pricing model of the addon.
      #
      #   @param tax_category [Symbol, Dodopayments::Models::TaxCategory] Tax category applied to this Addon
      #
      #   @param trial_billing [Symbol, Dodopayments::Models::AddonTrialBilling] When the addon bills in a trial of its subscription.
      #
      #   @param updated_at [Time] Updated time
      #
      #   @param description [String, nil] Optional description of the Addon
      #
      #   @param image [String, nil] Image of the Addon
      #
      #   @param max_quantity [Integer, nil] The maximum quantity of the addon for each unit of the product. Null means no li
      #
      #   @param price_tiers [Array<Dodopayments::Models::AddonPriceTier>, nil] The tiers of a volume or a graduated addon. Absent for a flat addon.
    end
  end
end

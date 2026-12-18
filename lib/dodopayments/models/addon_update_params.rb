# frozen_string_literal: true

module Dodopayments
  module Models
    # @see Dodopayments::Resources::Addons#update
    class AddonUpdateParams < Dodopayments::Internal::Type::BaseModel
      extend Dodopayments::Internal::Type::RequestParameters::Converter
      include Dodopayments::Internal::Type::RequestParameters

      # @!attribute id
      #
      #   @return [String]
      required :id, String

      # @!attribute currency
      #   The currency of the Addon
      #
      #   @return [Symbol, Dodopayments::Models::Currency, nil]
      optional :currency, enum: -> { Dodopayments::Currency }, nil?: true

      # @!attribute description
      #   Description of the Addon, optional and must be at most 1000 characters.
      #
      #   @return [String, nil]
      optional :description, String, nil?: true

      # @!attribute image_id
      #   Addon image id after its uploaded to S3. Pass `null` to remove the existing
      #   image, omit to keep it unchanged.
      #
      #   @return [String, nil]
      optional :image_id, String, nil?: true

      # @!attribute max_quantity
      #   The maximum quantity of the addon for each unit of the product. Pass `null` to
      #   remove the limit, omit to keep it unchanged. Current subscriptions do not
      #   change.
      #
      #   @return [Integer, nil]
      optional :max_quantity, Integer, nil?: true

      # @!attribute min_quantity
      #   The minimum quantity of the addon for each unit of the product. A value of 1 or
      #   more makes the addon required. Omit it to keep the current value. Current
      #   subscriptions do not change.
      #
      #   @return [Integer, nil]
      optional :min_quantity, Integer, nil?: true

      # @!attribute name
      #   Name of the Addon, optional and must be at most 100 characters.
      #
      #   @return [String, nil]
      optional :name, String, nil?: true

      # @!attribute price
      #   The unit price of a flat addon. For the volume and graduated pricing models, the
      #   server stores the first tier price.
      #
      #   @return [Integer, nil]
      optional :price, Integer, nil?: true

      # @!attribute price_tiers
      #   The tiers of a volume or a graduated addon. Omit them to keep the current tiers.
      #   A change to the flat pricing model removes the tiers.
      #
      #   @return [Array<Dodopayments::Models::AddonPriceTier>, nil]
      optional :price_tiers,
               -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::AddonPriceTier] },
               nil?: true

      # @!attribute pricing_model
      #   The pricing model of the addon. Omit it to keep the current model. A change
      #   applies to new carts and later changes, not to renewals.
      #
      #   @return [Symbol, Dodopayments::Models::AddonPricingModel, nil]
      optional :pricing_model, enum: -> { Dodopayments::AddonPricingModel }, nil?: true

      # @!attribute tax_category
      #   Tax category of the Addon.
      #
      #   @return [Symbol, Dodopayments::Models::TaxCategory, nil]
      optional :tax_category, enum: -> { Dodopayments::TaxCategory }, nil?: true

      # @!attribute trial_billing
      #   When the addon bills in a trial of its subscription. Omit it to keep the current
      #   value. A change applies to new signups and later changes, not to complete
      #   charges.
      #
      #   @return [Symbol, Dodopayments::Models::AddonTrialBilling, nil]
      optional :trial_billing, enum: -> { Dodopayments::AddonTrialBilling }, nil?: true

      # @!method initialize(id:, currency: nil, description: nil, image_id: nil, max_quantity: nil, min_quantity: nil, name: nil, price: nil, price_tiers: nil, pricing_model: nil, tax_category: nil, trial_billing: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::AddonUpdateParams} for more details.
      #
      #   @param id [String]
      #
      #   @param currency [Symbol, Dodopayments::Models::Currency, nil] The currency of the Addon
      #
      #   @param description [String, nil] Description of the Addon, optional and must be at most 1000 characters.
      #
      #   @param image_id [String, nil] Addon image id after its uploaded to S3.
      #
      #   @param max_quantity [Integer, nil] The maximum quantity of the addon for each unit of the product.
      #
      #   @param min_quantity [Integer, nil] The minimum quantity of the addon for each unit of the product. A value of 1 or
      #
      #   @param name [String, nil] Name of the Addon, optional and must be at most 100 characters.
      #
      #   @param price [Integer, nil] The unit price of a flat addon. For the volume and graduated pricing models, the
      #
      #   @param price_tiers [Array<Dodopayments::Models::AddonPriceTier>, nil] The tiers of a volume or a graduated addon. Omit them to keep the current tiers.
      #
      #   @param pricing_model [Symbol, Dodopayments::Models::AddonPricingModel, nil] The pricing model of the addon. Omit it to keep the current model. A change appl
      #
      #   @param tax_category [Symbol, Dodopayments::Models::TaxCategory, nil] Tax category of the Addon.
      #
      #   @param trial_billing [Symbol, Dodopayments::Models::AddonTrialBilling, nil] When the addon bills in a trial of its subscription. Omit it to keep the current
      #
      #   @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end

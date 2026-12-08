# frozen_string_literal: true

module Dodopayments
  module Models
    class InvoiceLine < Dodopayments::Internal::Type::BaseModel
      # @!attribute amount
      #
      #   @return [Integer]
      required :amount, Integer

      # @!attribute kind
      #
      #   @return [Symbol, Dodopayments::Models::InvoiceLine::Kind]
      required :kind, enum: -> { Dodopayments::InvoiceLine::Kind }

      # @!attribute quantity
      #   A usage line has a quantity of 1. Its amount is the full usage charge.
      #
      #   @return [Integer]
      required :quantity, Integer

      # @!attribute tax
      #
      #   @return [Integer]
      required :tax, Integer

      # @!attribute tax_inclusive
      #   `true` when `amount` includes `tax`.
      #
      #   @return [Boolean]
      required :tax_inclusive, Dodopayments::Internal::Type::Boolean

      # @!attribute unit_amount
      #
      #   @return [Integer]
      required :unit_amount, Integer

      # @!attribute addon_id
      #
      #   @return [String, nil]
      optional :addon_id, String, nil?: true

      # @!attribute description
      #
      #   @return [String, nil]
      optional :description, String, nil?: true

      # @!attribute name
      #
      #   @return [String, nil]
      optional :name, String, nil?: true

      # @!attribute period_end
      #
      #   @return [Time, nil]
      optional :period_end, Time, nil?: true

      # @!attribute period_start
      #
      #   @return [Time, nil]
      optional :period_start, Time, nil?: true

      # @!attribute pricing_caption
      #   The pricing caption of a Volume or Graduated addon line, for example "Graduated
      #   pricing: 10 × $9.00 + 15 × $7.20". It uses the amount of the line. Absent for
      #   each other line.
      #
      #   @return [String, nil]
      optional :pricing_caption, String, nil?: true

      # @!attribute pricing_model
      #   The pricing model of an addon line. It is `flat` for an addon line with no
      #   tiers. Absent for each other line.
      #
      #   @return [Symbol, Dodopayments::Models::AddonPricingModel, nil]
      optional :pricing_model, enum: -> { Dodopayments::AddonPricingModel }, nil?: true

      # @!attribute product_id
      #
      #   @return [String, nil]
      optional :product_id, String, nil?: true

      # @!attribute subscription_id
      #   The subscription of the line. An addon line with no subscription belongs to the
      #   one-time product in `product_id`.
      #
      #   @return [String, nil]
      optional :subscription_id, String, nil?: true

      # @!attribute tax_rate
      #   Tax percent times 100. For example, 1800 is 18%.
      #
      #   @return [Integer, nil]
      optional :tax_rate, Integer, nil?: true

      # @!method initialize(amount:, kind:, quantity:, tax:, tax_inclusive:, unit_amount:, addon_id: nil, description: nil, name: nil, period_end: nil, period_start: nil, pricing_caption: nil, pricing_model: nil, product_id: nil, subscription_id: nil, tax_rate: nil)
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::InvoiceLine} for more details.
      #
      #   One frozen line. Amounts are in the smallest currency unit.
      #
      #   @param amount [Integer]
      #
      #   @param kind [Symbol, Dodopayments::Models::InvoiceLine::Kind]
      #
      #   @param quantity [Integer] A usage line has a quantity of 1. Its amount is the full usage charge.
      #
      #   @param tax [Integer]
      #
      #   @param tax_inclusive [Boolean] `true` when `amount` includes `tax`.
      #
      #   @param unit_amount [Integer]
      #
      #   @param addon_id [String, nil]
      #
      #   @param description [String, nil]
      #
      #   @param name [String, nil]
      #
      #   @param period_end [Time, nil]
      #
      #   @param period_start [Time, nil]
      #
      #   @param pricing_caption [String, nil] The pricing caption of a Volume or Graduated addon line, for example
      #
      #   @param pricing_model [Symbol, Dodopayments::Models::AddonPricingModel, nil] The pricing model of an addon line. It is `flat` for an addon line with no tiers
      #
      #   @param product_id [String, nil]
      #
      #   @param subscription_id [String, nil] The subscription of the line. An addon line with no subscription belongs to the
      #
      #   @param tax_rate [Integer, nil] Tax percent times 100. For example, 1800 is 18%.

      # @see Dodopayments::Models::InvoiceLine#kind
      module Kind
        extend Dodopayments::Internal::Type::Enum

        SUBSCRIPTION = :subscription
        ADDON = :addon
        METER = :meter
        CREDIT_OVERAGE = :credit_overage
        ONE_TIME = :one_time

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end

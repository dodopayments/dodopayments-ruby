# frozen_string_literal: true

module Dodopayments
  module Models
    # @see Dodopayments::Resources::Subscriptions#preview_change_plan
    class SubscriptionPreviewChangePlanResponse < Dodopayments::Internal::Type::BaseModel
      # @!attribute immediate_charge
      #
      #   @return [Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge]
      required :immediate_charge,
               -> { Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge }

      # @!attribute new_plan
      #   Response struct representing subscription details
      #
      #   @return [Dodopayments::Models::Subscription]
      required :new_plan, -> { Dodopayments::Subscription }

      # @!attribute future_payments
      #   The renewals of the new plan, one item each time a code ends. Absent when the
      #   add-on discounts are off.
      #
      #   @return [Array<Dodopayments::Models::FuturePayment>, nil]
      optional :future_payments,
               -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::FuturePayment] },
               nil?: true

      # @!method initialize(immediate_charge:, new_plan:, future_payments: nil)
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::SubscriptionPreviewChangePlanResponse} for more details.
      #
      #   @param immediate_charge [Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge]
      #
      #   @param new_plan [Dodopayments::Models::Subscription] Response struct representing subscription details
      #
      #   @param future_payments [Array<Dodopayments::Models::FuturePayment>, nil] The renewals of the new plan, one item each time a code ends. Absent when the ad

      # @see Dodopayments::Models::SubscriptionPreviewChangePlanResponse#immediate_charge
      class ImmediateCharge < Dodopayments::Internal::Type::BaseModel
        # @!attribute effective_at
        #   When the plan change will be effective
        #
        #   @return [Time]
        required :effective_at, Time

        # @!attribute line_items
        #
        #   @return [Array<Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge::LineItem::Subscription, Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge::LineItem::Addon, Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge::LineItem::Meter>]
        required :line_items,
                 -> { Dodopayments::Internal::Type::ArrayOf[union: Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge::LineItem] }

        # @!attribute summary
        #
        #   @return [Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge::Summary]
        required :summary,
                 -> { Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge::Summary }

        # @!method initialize(effective_at:, line_items:, summary:)
        #   @param effective_at [Time] When the plan change will be effective
        #
        #   @param line_items [Array<Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge::LineItem::Subscription, Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge::LineItem::Addon, Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge::LineItem::Meter>]
        #
        #   @param summary [Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge::Summary]

        module LineItem
          extend Dodopayments::Internal::Type::Union

          discriminator :type

          variant :subscription,
                  -> { Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge::LineItem::Subscription }

          variant :addon,
                  -> { Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge::LineItem::Addon }

          variant :meter,
                  -> { Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge::LineItem::Meter }

          class Subscription < Dodopayments::Internal::Type::BaseModel
            # @!attribute id
            #
            #   @return [String]
            required :id, String

            # @!attribute currency
            #
            #   @return [Symbol, Dodopayments::Models::Currency]
            required :currency, enum: -> { Dodopayments::Currency }

            # @!attribute product_id
            #
            #   @return [String]
            required :product_id, String

            # @!attribute proration_factor
            #
            #   @return [Float]
            required :proration_factor, Float

            # @!attribute quantity
            #
            #   @return [Integer]
            required :quantity, Integer

            # @!attribute tax_inclusive
            #
            #   @return [Boolean]
            required :tax_inclusive, Dodopayments::Internal::Type::Boolean

            # @!attribute type
            #
            #   @return [Symbol, :subscription]
            required :type, const: :subscription

            # @!attribute unit_price
            #
            #   @return [Integer]
            required :unit_price, Integer

            # @!attribute description
            #
            #   @return [String, nil]
            optional :description, String, nil?: true

            # @!attribute name
            #
            #   @return [String, nil]
            optional :name, String, nil?: true

            # @!attribute tax
            #
            #   @return [Integer, nil]
            optional :tax, Integer, nil?: true

            # @!attribute tax_rate
            #
            #   @return [Float, nil]
            optional :tax_rate, Float, nil?: true

            # @!method initialize(id:, currency:, product_id:, proration_factor:, quantity:, tax_inclusive:, unit_price:, description: nil, name: nil, tax: nil, tax_rate: nil, type: :subscription)
            #   @param id [String]
            #   @param currency [Symbol, Dodopayments::Models::Currency]
            #   @param product_id [String]
            #   @param proration_factor [Float]
            #   @param quantity [Integer]
            #   @param tax_inclusive [Boolean]
            #   @param unit_price [Integer]
            #   @param description [String, nil]
            #   @param name [String, nil]
            #   @param tax [Integer, nil]
            #   @param tax_rate [Float, nil]
            #   @param type [Symbol, :subscription]
          end

          class Addon < Dodopayments::Internal::Type::BaseModel
            # @!attribute id
            #
            #   @return [String]
            required :id, String

            # @!attribute currency
            #
            #   @return [Symbol, Dodopayments::Models::Currency]
            required :currency, enum: -> { Dodopayments::Currency }

            # @!attribute name
            #
            #   @return [String]
            required :name, String

            # @!attribute pricing_model
            #   The pricing model of the addon line.
            #
            #   @return [Symbol, Dodopayments::Models::AddonPricingModel]
            required :pricing_model, enum: -> { Dodopayments::AddonPricingModel }

            # @!attribute proration_factor
            #
            #   @return [Float]
            required :proration_factor, Float

            # @!attribute quantity
            #
            #   @return [Integer]
            required :quantity, Integer

            # @!attribute tax_category
            #   Represents the different categories of taxation applicable to various products
            #   and services.
            #
            #   @return [Symbol, Dodopayments::Models::TaxCategory]
            required :tax_category, enum: -> { Dodopayments::TaxCategory }

            # @!attribute tax_inclusive
            #
            #   @return [Boolean]
            required :tax_inclusive, Dodopayments::Internal::Type::Boolean

            # @!attribute tax_rate
            #
            #   @return [Float]
            required :tax_rate, Float

            # @!attribute type
            #
            #   @return [Symbol, :addon]
            required :type, const: :addon

            # @!attribute unit_price
            #
            #   @return [Integer]
            required :unit_price, Integer

            # @!attribute description
            #
            #   @return [String, nil]
            optional :description, String, nil?: true

            # @!attribute line_total
            #   The amount of the line in `currency` minor units, before `proration_factor`.
            #   Like `unit_price`, it includes the tax when `tax_inclusive` is true. `tax` holds
            #   the tax of the line. `unit_price` is rounded, so `unit_price` times `quantity`
            #   can differ from this value.
            #
            #   @return [Integer, nil]
            optional :line_total, Integer, nil?: true

            # @!attribute price_breakdown
            #   The tiers that set the line price, in the addon currency. Absent for a flat
            #   addon. `unit_price` of a graduated addon is an average.
            #
            #   @return [Dodopayments::Models::PriceBreakdown, nil]
            optional :price_breakdown, -> { Dodopayments::PriceBreakdown }, nil?: true

            # @!attribute tax
            #
            #   @return [Integer, nil]
            optional :tax, Integer, nil?: true

            # @!method initialize(id:, currency:, name:, pricing_model:, proration_factor:, quantity:, tax_category:, tax_inclusive:, tax_rate:, unit_price:, description: nil, line_total: nil, price_breakdown: nil, tax: nil, type: :addon)
            #   Some parameter documentations has been truncated, see
            #   {Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge::LineItem::Addon}
            #   for more details.
            #
            #   @param id [String]
            #
            #   @param currency [Symbol, Dodopayments::Models::Currency]
            #
            #   @param name [String]
            #
            #   @param pricing_model [Symbol, Dodopayments::Models::AddonPricingModel] The pricing model of the addon line.
            #
            #   @param proration_factor [Float]
            #
            #   @param quantity [Integer]
            #
            #   @param tax_category [Symbol, Dodopayments::Models::TaxCategory] Represents the different categories of taxation applicable to various products a
            #
            #   @param tax_inclusive [Boolean]
            #
            #   @param tax_rate [Float]
            #
            #   @param unit_price [Integer]
            #
            #   @param description [String, nil]
            #
            #   @param line_total [Integer, nil] The amount of the line in `currency` minor units, before `proration_factor`. Lik
            #
            #   @param price_breakdown [Dodopayments::Models::PriceBreakdown, nil] The tiers that set the line price, in the addon currency. Absent for a flat addo
            #
            #   @param tax [Integer, nil]
            #
            #   @param type [Symbol, :addon]
          end

          class Meter < Dodopayments::Internal::Type::BaseModel
            # @!attribute id
            #
            #   @return [String]
            required :id, String

            # @!attribute chargeable_units
            #
            #   @return [String]
            required :chargeable_units, String

            # @!attribute currency
            #
            #   @return [Symbol, Dodopayments::Models::Currency]
            required :currency, enum: -> { Dodopayments::Currency }

            # @!attribute free_threshold
            #
            #   @return [Integer]
            required :free_threshold, Integer

            # @!attribute name
            #
            #   @return [String]
            required :name, String

            # @!attribute price_per_unit
            #
            #   @return [String]
            required :price_per_unit, String

            # @!attribute subtotal
            #
            #   @return [Integer]
            required :subtotal, Integer

            # @!attribute tax_inclusive
            #
            #   @return [Boolean]
            required :tax_inclusive, Dodopayments::Internal::Type::Boolean

            # @!attribute tax_rate
            #
            #   @return [Float]
            required :tax_rate, Float

            # @!attribute type
            #
            #   @return [Symbol, :meter]
            required :type, const: :meter

            # @!attribute units_consumed
            #
            #   @return [String]
            required :units_consumed, String

            # @!attribute description
            #
            #   @return [String, nil]
            optional :description, String, nil?: true

            # @!attribute tax
            #
            #   @return [Integer, nil]
            optional :tax, Integer, nil?: true

            # @!method initialize(id:, chargeable_units:, currency:, free_threshold:, name:, price_per_unit:, subtotal:, tax_inclusive:, tax_rate:, units_consumed:, description: nil, tax: nil, type: :meter)
            #   @param id [String]
            #   @param chargeable_units [String]
            #   @param currency [Symbol, Dodopayments::Models::Currency]
            #   @param free_threshold [Integer]
            #   @param name [String]
            #   @param price_per_unit [String]
            #   @param subtotal [Integer]
            #   @param tax_inclusive [Boolean]
            #   @param tax_rate [Float]
            #   @param units_consumed [String]
            #   @param description [String, nil]
            #   @param tax [Integer, nil]
            #   @param type [Symbol, :meter]
          end

          # @!method self.variants
          #   @return [Array(Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge::LineItem::Subscription, Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge::LineItem::Addon, Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge::LineItem::Meter)]
        end

        # @see Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge#summary
        class Summary < Dodopayments::Internal::Type::BaseModel
          # @!attribute currency
          #
          #   @return [Symbol, Dodopayments::Models::Currency]
          required :currency, enum: -> { Dodopayments::Currency }

          # @!attribute customer_credits
          #   Net credit movement in the smallest unit of `customer_credits_currency` (e.g.
          #   cents). Read `customer_credits_currency` for the currency. It can differ from
          #   `currency`. **Negative** – credits were deducted from the customer's balance to
          #   offset the charge (typical on upgrades). **Positive** – credits were added to
          #   the customer's balance, either from a downgrade proration refund or from
          #   topping-up the wallet to meet a gateway minimum-charge threshold. **Zero** – no
          #   credit movement occurred.
          #
          #   @return [Integer]
          required :customer_credits, Integer

          # @!attribute customer_credits_currency
          #   This field gives the currency of `customer_credits`. The credit wallet uses the
          #   subscription currency.
          #
          #   @return [Symbol, Dodopayments::Models::Currency]
          required :customer_credits_currency, enum: -> { Dodopayments::Currency }

          # @!attribute settlement_amount
          #
          #   @return [Integer]
          required :settlement_amount, Integer

          # @!attribute settlement_currency
          #
          #   @return [Symbol, Dodopayments::Models::Currency]
          required :settlement_currency, enum: -> { Dodopayments::Currency }

          # @!attribute total_amount
          #
          #   @return [Integer]
          required :total_amount, Integer

          # @!attribute settlement_tax
          #
          #   @return [Integer, nil]
          optional :settlement_tax, Integer, nil?: true

          # @!attribute tax
          #
          #   @return [Integer, nil]
          optional :tax, Integer, nil?: true

          # @!method initialize(currency:, customer_credits:, customer_credits_currency:, settlement_amount:, settlement_currency:, total_amount:, settlement_tax: nil, tax: nil)
          #   Some parameter documentations has been truncated, see
          #   {Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge::Summary}
          #   for more details.
          #
          #   @param currency [Symbol, Dodopayments::Models::Currency]
          #
          #   @param customer_credits [Integer] Net credit movement in the smallest unit of `customer_credits_currency` (e.g. ce
          #
          #   @param customer_credits_currency [Symbol, Dodopayments::Models::Currency] This field gives the currency of `customer_credits`.
          #
          #   @param settlement_amount [Integer]
          #
          #   @param settlement_currency [Symbol, Dodopayments::Models::Currency]
          #
          #   @param total_amount [Integer]
          #
          #   @param settlement_tax [Integer, nil]
          #
          #   @param tax [Integer, nil]
        end
      end
    end
  end
end

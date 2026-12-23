# frozen_string_literal: true

module Dodopayments
  module Models
    # @see Dodopayments::Resources::CheckoutSessions#preview
    class CheckoutSessionPreviewResponse < Dodopayments::Internal::Type::BaseModel
      # @!attribute billing_country
      #   Billing country
      #
      #   @return [Symbol, Dodopayments::Models::CountryCode]
      required :billing_country, enum: -> { Dodopayments::CountryCode }

      # @!attribute currency
      #   Currency in which the calculations were made
      #
      #   @return [Symbol, Dodopayments::Models::Currency]
      required :currency, enum: -> { Dodopayments::Currency }

      # @!attribute current_breakup
      #   Breakup of the current payment
      #
      #   @return [Dodopayments::Models::CheckoutSessionPreviewResponse::CurrentBreakup]
      required :current_breakup, -> { Dodopayments::Models::CheckoutSessionPreviewResponse::CurrentBreakup }

      # @!attribute is_byop
      #   Whether the payment will be routed through the merchant's own processor (BYOP).
      #   True when the session's business has a BYOP route configured for the billing
      #   country; in that case the quoted amounts exclude Dodo-computed tax because the
      #   merchant is MoR and owns tax.
      #
      #   @return [Boolean]
      required :is_byop, Dodopayments::Internal::Type::Boolean

      # @!attribute payment_method_required
      #   False when the customer can confirm this session with no card: a one-time cart
      #   whose total due today is 0, or a subscription cart that passes the card-optional
      #   gate. True for every other cart.
      #
      #   @return [Boolean]
      required :payment_method_required, Dodopayments::Internal::Type::Boolean

      # @!attribute product_cart
      #   The total product cart
      #
      #   @return [Array<Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart>]
      required :product_cart,
               -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart] }

      # @!attribute total_price
      #   Total calculate price of the product cart
      #
      #   @return [Integer]
      required :total_price, Integer

      # @!attribute discount_coverage
      #   The lines that each code covers. Absent when the add-on discounts are off.
      #
      #   @return [Array<Dodopayments::Models::DiscountCoverage>, nil]
      optional :discount_coverage,
               -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::DiscountCoverage] },
               nil?: true

      # @!attribute discount_holds
      #   The codes that reached `usage_limit` only because unpaid payments hold uses of
      #   them. A new customer cannot redeem such a code.
      #
      #   @return [Array<Dodopayments::Models::CheckoutSessionPreviewResponse::DiscountHold>, nil]
      optional :discount_holds,
               -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::Models::CheckoutSessionPreviewResponse::DiscountHold] }

      # @!attribute future_payments
      #   The renewals of the subscription, one item each time a code ends. Empty for a
      #   cart of more than one subscription: `subscriptions` gives the renewals of each
      #   one. Absent when the add-on discounts are off.
      #
      #   @return [Array<Dodopayments::Models::FuturePayment>, nil]
      optional :future_payments,
               -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::FuturePayment] },
               nil?: true

      # @!attribute next_billing_date
      #   The upcoming billing date for subscriptions, computed relative to now: with a
      #   trial it is `now + trial_period_days`, otherwise `now + payment frequency`.
      #   `None` for one-time-only carts. This is a preview estimate; the authoritative
      #   value is set when the subscription activates. For a cart of more than one
      #   subscription, this is the earliest date of the cart. `subscriptions` gives the
      #   date of each subscription.
      #
      #   @return [Time, nil]
      optional :next_billing_date, Time, nil?: true

      # @!attribute recurring_breakup
      #   Breakup of recurring payments (None for one-time only)
      #
      #   @return [Dodopayments::Models::CheckoutSessionPreviewResponse::RecurringBreakup, nil]
      optional :recurring_breakup,
               -> { Dodopayments::Models::CheckoutSessionPreviewResponse::RecurringBreakup },
               nil?: true

      # @!attribute subscriptions
      #   One entry for each subscription of a cart that holds more than one. Each
      #   subscription renews on its own schedule, so the checkout shows each one here.
      #
      #   @return [Array<Dodopayments::Models::CheckoutSessionPreviewResponse::Subscription>, nil]
      optional :subscriptions,
               -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::Models::CheckoutSessionPreviewResponse::Subscription] },
               nil?: true

      # @!attribute tax_id_business_name
      #   Registered business name from the official registry (EU/GB/AU) when found
      #
      #   @return [String, nil]
      optional :tax_id_business_name, String, nil?: true

      # @!attribute tax_id_err_msg
      #   Error message if tax ID validation failed
      #
      #   @return [String, nil]
      optional :tax_id_err_msg, String, nil?: true

      # @!attribute tax_id_format_name
      #   The matched tax ID notation (e.g. "VAT Number", "GSTIN") when valid
      #
      #   @return [String, nil]
      optional :tax_id_format_name, String, nil?: true

      # @!attribute total_tax
      #   Total tax
      #
      #   @return [Integer, nil]
      optional :total_tax, Integer, nil?: true

      # @!attribute trial_amount
      #   Per-unit trial amount after discounts, in the price currency's minor units
      #   (pre-quantity, pre-tax; see `current_breakup` for the taxed total due today).
      #   Only present for a paid trial; `None` for a free trial or no trial. Always
      #   `None` for a cart of more than one subscription.
      #
      #   @return [Integer, nil]
      optional :trial_amount, Integer, nil?: true

      # @!attribute trial_period_days
      #   Effective trial duration in days for the subscription line, when there's a trial
      #   (free or paid). `None` if no subscription or no trial. Always `None` for a cart
      #   of more than one subscription. Read the trial of each subscription from
      #   `subscriptions`.
      #
      #   @return [Integer, nil]
      optional :trial_period_days, Integer, nil?: true

      # @!method initialize(billing_country:, currency:, current_breakup:, is_byop:, payment_method_required:, product_cart:, total_price:, discount_coverage: nil, discount_holds: nil, future_payments: nil, next_billing_date: nil, recurring_breakup: nil, subscriptions: nil, tax_id_business_name: nil, tax_id_err_msg: nil, tax_id_format_name: nil, total_tax: nil, trial_amount: nil, trial_period_days: nil)
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::CheckoutSessionPreviewResponse} for more details.
      #
      #   The quote of a session, and the merchant data that only the preview shows.
      #
      #   @param billing_country [Symbol, Dodopayments::Models::CountryCode] Billing country
      #
      #   @param currency [Symbol, Dodopayments::Models::Currency] Currency in which the calculations were made
      #
      #   @param current_breakup [Dodopayments::Models::CheckoutSessionPreviewResponse::CurrentBreakup] Breakup of the current payment
      #
      #   @param is_byop [Boolean] Whether the payment will be routed through the merchant's own
      #
      #   @param payment_method_required [Boolean] False when the customer can confirm this session with no card: a
      #
      #   @param product_cart [Array<Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart>] The total product cart
      #
      #   @param total_price [Integer] Total calculate price of the product cart
      #
      #   @param discount_coverage [Array<Dodopayments::Models::DiscountCoverage>, nil] The lines that each code covers. Absent when the add-on discounts are off.
      #
      #   @param discount_holds [Array<Dodopayments::Models::CheckoutSessionPreviewResponse::DiscountHold>] The codes that reached `usage_limit` only because unpaid payments hold uses of t
      #
      #   @param future_payments [Array<Dodopayments::Models::FuturePayment>, nil] The renewals of the subscription, one item each time a code ends. Empty for a ca
      #
      #   @param next_billing_date [Time, nil] The upcoming billing date for subscriptions, computed relative to now:
      #
      #   @param recurring_breakup [Dodopayments::Models::CheckoutSessionPreviewResponse::RecurringBreakup, nil] Breakup of recurring payments (None for one-time only)
      #
      #   @param subscriptions [Array<Dodopayments::Models::CheckoutSessionPreviewResponse::Subscription>, nil] One entry for each subscription of a cart that holds more than one. Each
      #
      #   @param tax_id_business_name [String, nil] Registered business name from the official registry (EU/GB/AU) when found
      #
      #   @param tax_id_err_msg [String, nil] Error message if tax ID validation failed
      #
      #   @param tax_id_format_name [String, nil] The matched tax ID notation (e.g. "VAT Number", "GSTIN") when valid
      #
      #   @param total_tax [Integer, nil] Total tax
      #
      #   @param trial_amount [Integer, nil] Per-unit trial amount after discounts, in the price currency's minor units
      #
      #   @param trial_period_days [Integer, nil] Effective trial duration in days for the subscription line, when

      # @see Dodopayments::Models::CheckoutSessionPreviewResponse#current_breakup
      class CurrentBreakup < Dodopayments::Internal::Type::BaseModel
        # @!attribute discount
        #   Total discount amount
        #
        #   @return [Integer]
        required :discount, Integer

        # @!attribute subtotal
        #   Subtotal before discount (pre-tax original prices)
        #
        #   @return [Integer]
        required :subtotal, Integer

        # @!attribute total_amount
        #   Total amount to be charged (final amount after all calculations)
        #
        #   @return [Integer]
        required :total_amount, Integer

        # @!attribute tax
        #   Total tax amount
        #
        #   @return [Integer, nil]
        optional :tax, Integer, nil?: true

        # @!method initialize(discount:, subtotal:, total_amount:, tax: nil)
        #   Breakup of the current payment
        #
        #   @param discount [Integer] Total discount amount
        #
        #   @param subtotal [Integer] Subtotal before discount (pre-tax original prices)
        #
        #   @param total_amount [Integer] Total amount to be charged (final amount after all calculations)
        #
        #   @param tax [Integer, nil] Total tax amount
      end

      class ProductCart < Dodopayments::Internal::Type::BaseModel
        # @!attribute credit_entitlements
        #   Credit entitlements that will be granted upon purchase
        #
        #   @return [Array<Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart::CreditEntitlement>]
        required :credit_entitlements,
                 -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart::CreditEntitlement] }

        # @!attribute currency
        #   the currency in which the calculatiosn were made
        #
        #   @return [Symbol, Dodopayments::Models::Currency]
        required :currency, enum: -> { Dodopayments::Currency }

        # @!attribute discounted_price
        #   discounted price
        #
        #   @return [Integer]
        required :discounted_price, Integer

        # @!attribute is_subscription
        #   Whether this is a subscription product (affects tax calculation in breakup)
        #
        #   @return [Boolean]
        required :is_subscription, Dodopayments::Internal::Type::Boolean

        # @!attribute is_usage_based
        #
        #   @return [Boolean]
        required :is_usage_based, Dodopayments::Internal::Type::Boolean

        # @!attribute meters
        #
        #   @return [Array<Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart::Meter>]
        required :meters,
                 -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart::Meter] }

        # @!attribute og_currency
        #   the product currency
        #
        #   @return [Symbol, Dodopayments::Models::Currency]
        required :og_currency, enum: -> { Dodopayments::Currency }

        # @!attribute og_price
        #   original price of the product
        #
        #   @return [Integer]
        required :og_price, Integer

        # @!attribute product_id
        #   unique id of the product
        #
        #   @return [String]
        required :product_id, String

        # @!attribute quantity
        #   Quanitity
        #
        #   @return [Integer]
        required :quantity, Integer

        # @!attribute tax_category
        #   tax category
        #
        #   @return [Symbol, Dodopayments::Models::TaxCategory]
        required :tax_category, enum: -> { Dodopayments::TaxCategory }

        # @!attribute tax_inclusive
        #   Whether tax is included in the price
        #
        #   @return [Boolean]
        required :tax_inclusive, Dodopayments::Internal::Type::Boolean

        # @!attribute tax_rate
        #   tax rate
        #
        #   @return [Integer]
        required :tax_rate, Integer

        # @!attribute addons
        #
        #   @return [Array<Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart::Addon>, nil]
        optional :addons,
                 -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart::Addon] },
                 nil?: true

        # @!attribute applied_discounts
        #   The codes that reduce the product line, with the deduction of each code on the
        #   line. Absent when the add-on discounts are off.
        #
        #   @return [Array<Dodopayments::Models::AppliedDiscount>, nil]
        optional :applied_discounts,
                 -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::AppliedDiscount] },
                 nil?: true

        # @!attribute description
        #
        #   @return [String, nil]
        optional :description, String, nil?: true

        # @!attribute discount_amount
        #   Percentage rate (basis points) of the applicable percentage code; null for flat
        #   codes (their deduction is `og_price - discounted_price`).
        #
        #   @return [Integer, nil]
        optional :discount_amount, Integer, nil?: true

        # @!attribute discount_cycle
        #   number of cycles the discount will apply
        #
        #   @return [Integer, nil]
        optional :discount_cycle, Integer, nil?: true

        # @!attribute monthly_equivalent
        #   The monthly equivalent of the yearly unit price after discounts, in minor units
        #   of `currency`. Only the hosted checkout sets it, when the business shows yearly
        #   plans as monthly. The value is only for display. The order summary shows the
        #   amounts that we charge.
        #
        #   @return [Integer, nil]
        optional :monthly_equivalent, Integer, nil?: true

        # @!attribute name
        #   name of the product
        #
        #   @return [String, nil]
        optional :name, String, nil?: true

        # @!attribute stacked_discount_bps
        #   The saving of all the applied discount codes together, in basis points of the
        #   unit price before the codes, rounded down. Null when no code changes the price.
        #
        #   @return [Integer, nil]
        optional :stacked_discount_bps, Integer, nil?: true

        # @!attribute tax
        #   total tax
        #
        #   @return [Integer, nil]
        optional :tax, Integer, nil?: true

        # @!method initialize(credit_entitlements:, currency:, discounted_price:, is_subscription:, is_usage_based:, meters:, og_currency:, og_price:, product_id:, quantity:, tax_category:, tax_inclusive:, tax_rate:, addons: nil, applied_discounts: nil, description: nil, discount_amount: nil, discount_cycle: nil, monthly_equivalent: nil, name: nil, stacked_discount_bps: nil, tax: nil)
        #   Some parameter documentations has been truncated, see
        #   {Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart} for more
        #   details.
        #
        #   @param credit_entitlements [Array<Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart::CreditEntitlement>] Credit entitlements that will be granted upon purchase
        #
        #   @param currency [Symbol, Dodopayments::Models::Currency] the currency in which the calculatiosn were made
        #
        #   @param discounted_price [Integer] discounted price
        #
        #   @param is_subscription [Boolean] Whether this is a subscription product (affects tax calculation in breakup)
        #
        #   @param is_usage_based [Boolean]
        #
        #   @param meters [Array<Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart::Meter>]
        #
        #   @param og_currency [Symbol, Dodopayments::Models::Currency] the product currency
        #
        #   @param og_price [Integer] original price of the product
        #
        #   @param product_id [String] unique id of the product
        #
        #   @param quantity [Integer] Quanitity
        #
        #   @param tax_category [Symbol, Dodopayments::Models::TaxCategory] tax category
        #
        #   @param tax_inclusive [Boolean] Whether tax is included in the price
        #
        #   @param tax_rate [Integer] tax rate
        #
        #   @param addons [Array<Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart::Addon>, nil]
        #
        #   @param applied_discounts [Array<Dodopayments::Models::AppliedDiscount>, nil] The codes that reduce the product line, with the deduction of each code on the l
        #
        #   @param description [String, nil]
        #
        #   @param discount_amount [Integer, nil] Percentage rate (basis points) of the applicable percentage code; null
        #
        #   @param discount_cycle [Integer, nil] number of cycles the discount will apply
        #
        #   @param monthly_equivalent [Integer, nil] The monthly equivalent of the yearly unit price after discounts, in minor units
        #
        #   @param name [String, nil] name of the product
        #
        #   @param stacked_discount_bps [Integer, nil] The saving of all the applied discount codes together, in basis points of the un
        #
        #   @param tax [Integer, nil] total tax

        class CreditEntitlement < Dodopayments::Internal::Type::BaseModel
          # @!attribute credit_entitlement_id
          #   ID of the credit entitlement
          #
          #   @return [String]
          required :credit_entitlement_id, String

          # @!attribute credit_entitlement_name
          #   Name of the credit entitlement
          #
          #   @return [String]
          required :credit_entitlement_name, String

          # @!attribute credit_entitlement_unit
          #   Unit label (e.g. "API Calls", "Tokens")
          #
          #   @return [String]
          required :credit_entitlement_unit, String

          # @!attribute credits_amount
          #   Number of credits granted
          #
          #   @return [String]
          required :credits_amount, String

          # @!attribute overage
          #   Price of each credit used beyond the balance. Null when overage is not billed.
          #
          #   @return [Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart::CreditEntitlement::Overage, nil]
          optional :overage,
                   -> { Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart::CreditEntitlement::Overage },
                   nil?: true

          # @!method initialize(credit_entitlement_id:, credit_entitlement_name:, credit_entitlement_unit:, credits_amount:, overage: nil)
          #   Minimal credit entitlement info shown at checkout — what credits the customer
          #   will receive
          #
          #   @param credit_entitlement_id [String] ID of the credit entitlement
          #
          #   @param credit_entitlement_name [String] Name of the credit entitlement
          #
          #   @param credit_entitlement_unit [String] Unit label (e.g. "API Calls", "Tokens")
          #
          #   @param credits_amount [String] Number of credits granted
          #
          #   @param overage [Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart::CreditEntitlement::Overage, nil] Price of each credit used beyond the balance. Null when overage is not billed.

          # @see Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart::CreditEntitlement#overage
          class Overage < Dodopayments::Internal::Type::BaseModel
            # @!attribute currency
            #
            #   @return [Symbol, Dodopayments::Models::Currency]
            required :currency, enum: -> { Dodopayments::Currency }

            # @!attribute price_per_unit
            #   Price of one credit, in the lowest denomination of `currency`
            #
            #   @return [String]
            required :price_per_unit, String

            # @!method initialize(currency:, price_per_unit:)
            #   Price of each credit used beyond the balance. Null when overage is not billed.
            #
            #   @param currency [Symbol, Dodopayments::Models::Currency]
            #
            #   @param price_per_unit [String] Price of one credit, in the lowest denomination of `currency`
          end
        end

        class Meter < Dodopayments::Internal::Type::BaseModel
          # @!attribute measurement_unit
          #
          #   @return [String]
          required :measurement_unit, String

          # @!attribute name
          #
          #   @return [String]
          required :name, String

          # @!attribute price_per_unit
          #
          #   @return [String]
          required :price_per_unit, String

          # @!attribute credit_entitlement_id
          #   The credit entitlement that the usage draws from. Null when the meter bills in
          #   money.
          #
          #   @return [String, nil]
          optional :credit_entitlement_id, String, nil?: true

          # @!attribute description
          #
          #   @return [String, nil]
          optional :description, String, nil?: true

          # @!attribute free_threshold
          #
          #   @return [Integer, nil]
          optional :free_threshold, Integer, nil?: true

          # @!attribute meter_units_per_credit
          #   Number of meter units that use one credit
          #
          #   @return [String, nil]
          optional :meter_units_per_credit, String, nil?: true

          # @!method initialize(measurement_unit:, name:, price_per_unit:, credit_entitlement_id: nil, description: nil, free_threshold: nil, meter_units_per_credit: nil)
          #   Some parameter documentations has been truncated, see
          #   {Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart::Meter} for
          #   more details.
          #
          #   @param measurement_unit [String]
          #
          #   @param name [String]
          #
          #   @param price_per_unit [String]
          #
          #   @param credit_entitlement_id [String, nil] The credit entitlement that the usage draws from. Null when the meter bills in m
          #
          #   @param description [String, nil]
          #
          #   @param free_threshold [Integer, nil]
          #
          #   @param meter_units_per_credit [String, nil] Number of meter units that use one credit
        end

        class Addon < Dodopayments::Internal::Type::BaseModel
          # @!attribute addon_id
          #
          #   @return [String]
          required :addon_id, String

          # @!attribute currency
          #
          #   @return [Symbol, Dodopayments::Models::Currency]
          required :currency, enum: -> { Dodopayments::Currency }

          # @!attribute discounted_price
          #
          #   @return [Integer]
          required :discounted_price, Integer

          # @!attribute max_quantity_reached
          #   True when one more unit of this addon puts the cart above the cart value limit
          #   of the business. False when the limit does not apply to the business.
          #
          #   @return [Boolean]
          required :max_quantity_reached, Dodopayments::Internal::Type::Boolean

          # @!attribute name
          #
          #   @return [String]
          required :name, String

          # @!attribute og_currency
          #
          #   @return [Symbol, Dodopayments::Models::Currency]
          required :og_currency, enum: -> { Dodopayments::Currency }

          # @!attribute og_price
          #
          #   @return [Integer]
          required :og_price, Integer

          # @!attribute pricing_model
          #   The pricing model of the addon.
          #
          #   @return [Symbol, Dodopayments::Models::AddonPricingModel]
          required :pricing_model, enum: -> { Dodopayments::AddonPricingModel }

          # @!attribute quantity
          #
          #   @return [Integer]
          required :quantity, Integer

          # @!attribute single_quantity_price
          #   Per-unit price in `currency`, converted and adaptive-priced but pre-tax and
          #   pre-discount (both depend on quantity and the rest of the cart). Set even when
          #   `quantity` is 0, so the checkout page can price the addon before the buyer has
          #   selected any.
          #
          #   @return [Integer]
          required :single_quantity_price, Integer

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
          #   @return [Integer]
          required :tax_rate, Integer

          # @!attribute applied_discounts
          #   The codes that reduce this add-on line, with the deduction of each code on the
          #   line. Absent when the add-on discounts are off.
          #
          #   @return [Array<Dodopayments::Models::AppliedDiscount>, nil]
          optional :applied_discounts,
                   -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::AppliedDiscount] },
                   nil?: true

          # @!attribute billing_starts_at
          #   The trial end, when the add-on bills from the trial end: an At trial end add-on
          #   of a subscription in a trial. Absent in each other case.
          #
          #   @return [Time, nil]
          optional :billing_starts_at, Time, nil?: true

          # @!attribute description
          #
          #   @return [String, nil]
          optional :description, String, nil?: true

          # @!attribute discount_amount
          #   Percentage rate (basis points) of the applicable percentage code; null for flat
          #   codes (their deduction is `og_price - discounted_price`).
          #
          #   @return [Integer, nil]
          optional :discount_amount, Integer, nil?: true

          # @!attribute price_breakdown
          #   The tiers that set the line price, in the addon currency. Absent for a flat
          #   addon.
          #
          #   @return [Dodopayments::Models::PriceBreakdown, nil]
          optional :price_breakdown, -> { Dodopayments::PriceBreakdown }, nil?: true

          # @!attribute tax
          #
          #   @return [Integer, nil]
          optional :tax, Integer, nil?: true

          # @!method initialize(addon_id:, currency:, discounted_price:, max_quantity_reached:, name:, og_currency:, og_price:, pricing_model:, quantity:, single_quantity_price:, tax_category:, tax_inclusive:, tax_rate:, applied_discounts: nil, billing_starts_at: nil, description: nil, discount_amount: nil, price_breakdown: nil, tax: nil)
          #   Some parameter documentations has been truncated, see
          #   {Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart::Addon} for
          #   more details.
          #
          #   @param addon_id [String]
          #
          #   @param currency [Symbol, Dodopayments::Models::Currency]
          #
          #   @param discounted_price [Integer]
          #
          #   @param max_quantity_reached [Boolean] True when one more unit of this addon puts the cart above the cart value limit o
          #
          #   @param name [String]
          #
          #   @param og_currency [Symbol, Dodopayments::Models::Currency]
          #
          #   @param og_price [Integer]
          #
          #   @param pricing_model [Symbol, Dodopayments::Models::AddonPricingModel] The pricing model of the addon.
          #
          #   @param quantity [Integer]
          #
          #   @param single_quantity_price [Integer] Per-unit price in `currency`, converted and adaptive-priced but pre-tax
          #
          #   @param tax_category [Symbol, Dodopayments::Models::TaxCategory] Represents the different categories of taxation applicable to various products a
          #
          #   @param tax_inclusive [Boolean]
          #
          #   @param tax_rate [Integer]
          #
          #   @param applied_discounts [Array<Dodopayments::Models::AppliedDiscount>, nil] The codes that reduce this add-on line, with the deduction of each code on the l
          #
          #   @param billing_starts_at [Time, nil] The trial end, when the add-on bills from the trial end: an At trial end add-on
          #
          #   @param description [String, nil]
          #
          #   @param discount_amount [Integer, nil] Percentage rate (basis points) of the applicable percentage code; null
          #
          #   @param price_breakdown [Dodopayments::Models::PriceBreakdown, nil] The tiers that set the line price, in the addon currency. Absent for a flat addo
          #
          #   @param tax [Integer, nil]
        end
      end

      class DiscountHold < Dodopayments::Internal::Type::BaseModel
        # @!attribute code
        #
        #   @return [String]
        required :code, String

        # @!attribute discount_id
        #
        #   @return [String]
        required :discount_id, String

        # @!attribute times_reserved
        #   The uses that unpaid payments and open invoices hold now.
        #
        #   @return [Integer]
        required :times_reserved, Integer

        # @!attribute times_used
        #
        #   @return [Integer]
        required :times_used, Integer

        # @!attribute usage_limit
        #
        #   @return [Integer]
        required :usage_limit, Integer

        # @!method initialize(code:, discount_id:, times_reserved:, times_used:, usage_limit:)
        #   A discount code that holds of unpaid payments fill.
        #
        #   @param code [String]
        #
        #   @param discount_id [String]
        #
        #   @param times_reserved [Integer] The uses that unpaid payments and open invoices hold now.
        #
        #   @param times_used [Integer]
        #
        #   @param usage_limit [Integer]
      end

      # @see Dodopayments::Models::CheckoutSessionPreviewResponse#recurring_breakup
      class RecurringBreakup < Dodopayments::Internal::Type::BaseModel
        # @!attribute discount
        #   Total discount amount
        #
        #   @return [Integer]
        required :discount, Integer

        # @!attribute subtotal
        #   Subtotal before discount (pre-tax original prices)
        #
        #   @return [Integer]
        required :subtotal, Integer

        # @!attribute total_amount
        #   Total recurring amount including tax
        #
        #   @return [Integer]
        required :total_amount, Integer

        # @!attribute tax
        #   Total tax on recurring payments
        #
        #   @return [Integer, nil]
        optional :tax, Integer, nil?: true

        # @!method initialize(discount:, subtotal:, total_amount:, tax: nil)
        #   Breakup of recurring payments (None for one-time only)
        #
        #   @param discount [Integer] Total discount amount
        #
        #   @param subtotal [Integer] Subtotal before discount (pre-tax original prices)
        #
        #   @param total_amount [Integer] Total recurring amount including tax
        #
        #   @param tax [Integer, nil] Total tax on recurring payments
      end

      class Subscription < Dodopayments::Internal::Type::BaseModel
        # @!attribute amount_due_now
        #   The amount this subscription charges today, including tax.
        #
        #   @return [Integer]
        required :amount_due_now, Integer

        # @!attribute product_id
        #   The subscription product.
        #
        #   @return [String]
        required :product_id, String

        # @!attribute recurring_amount
        #   The amount of each renewal, including tax.
        #
        #   @return [Integer]
        required :recurring_amount, Integer

        # @!attribute discount_coverage
        #   The lines of this subscription that each code covers. Absent when the add-on
        #   discounts are off.
        #
        #   @return [Array<Dodopayments::Models::DiscountCoverage>, nil]
        optional :discount_coverage,
                 -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::DiscountCoverage] },
                 nil?: true

        # @!attribute future_payments
        #   The renewals of this subscription, one item each time a code ends. Absent when
        #   the add-on discounts are off.
        #
        #   @return [Array<Dodopayments::Models::FuturePayment>, nil]
        optional :future_payments,
                 -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::FuturePayment] },
                 nil?: true

        # @!attribute next_billing_date
        #   A preview of the first renewal date. The date is set when the subscription
        #   activates.
        #
        #   @return [Time, nil]
        optional :next_billing_date, Time, nil?: true

        # @!attribute recurring_tax
        #   The tax in `recurring_amount`.
        #
        #   @return [Integer, nil]
        optional :recurring_tax, Integer, nil?: true

        # @!attribute tax_due_now
        #   The tax in `amount_due_now`.
        #
        #   @return [Integer, nil]
        optional :tax_due_now, Integer, nil?: true

        # @!attribute trial_period_days
        #   The trial duration in days. `None` when the subscription has no trial.
        #
        #   @return [Integer, nil]
        optional :trial_period_days, Integer, nil?: true

        # @!method initialize(amount_due_now:, product_id:, recurring_amount:, discount_coverage: nil, future_payments: nil, next_billing_date: nil, recurring_tax: nil, tax_due_now: nil, trial_period_days: nil)
        #   Some parameter documentations has been truncated, see
        #   {Dodopayments::Models::CheckoutSessionPreviewResponse::Subscription} for more
        #   details.
        #
        #   The quote of one subscription in a cart of several.
        #
        #   @param amount_due_now [Integer] The amount this subscription charges today, including tax.
        #
        #   @param product_id [String] The subscription product.
        #
        #   @param recurring_amount [Integer] The amount of each renewal, including tax.
        #
        #   @param discount_coverage [Array<Dodopayments::Models::DiscountCoverage>, nil] The lines of this subscription that each code covers. Absent when the add-on dis
        #
        #   @param future_payments [Array<Dodopayments::Models::FuturePayment>, nil] The renewals of this subscription, one item each time a code ends. Absent when t
        #
        #   @param next_billing_date [Time, nil] A preview of the first renewal date. The date is set when the subscription activ
        #
        #   @param recurring_tax [Integer, nil] The tax in `recurring_amount`.
        #
        #   @param tax_due_now [Integer, nil] The tax in `amount_due_now`.
        #
        #   @param trial_period_days [Integer, nil] The trial duration in days. `None` when the subscription has no trial.
      end
    end
  end
end

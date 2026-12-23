# typed: strong

module Dodopayments
  module Models
    class CheckoutSessionPreviewResponse < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::Models::CheckoutSessionPreviewResponse,
            Dodopayments::Internal::AnyHash
          )
        end

      # Billing country
      sig { returns(Dodopayments::CountryCode::TaggedSymbol) }
      attr_accessor :billing_country

      # Currency in which the calculations were made
      sig { returns(Dodopayments::Currency::TaggedSymbol) }
      attr_accessor :currency

      # Breakup of the current payment
      sig do
        returns(
          Dodopayments::Models::CheckoutSessionPreviewResponse::CurrentBreakup
        )
      end
      attr_reader :current_breakup

      sig do
        params(
          current_breakup:
            Dodopayments::Models::CheckoutSessionPreviewResponse::CurrentBreakup::OrHash
        ).void
      end
      attr_writer :current_breakup

      # Whether the payment will be routed through the merchant's own processor (BYOP).
      # True when the session's business has a BYOP route configured for the billing
      # country; in that case the quoted amounts exclude Dodo-computed tax because the
      # merchant is MoR and owns tax.
      sig { returns(T::Boolean) }
      attr_accessor :is_byop

      # False when the customer can confirm this session with no card: a one-time cart
      # whose total due today is 0, or a subscription cart that passes the card-optional
      # gate. True for every other cart.
      sig { returns(T::Boolean) }
      attr_accessor :payment_method_required

      # The total product cart
      sig do
        returns(
          T::Array[
            Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart
          ]
        )
      end
      attr_accessor :product_cart

      # Total calculate price of the product cart
      sig { returns(Integer) }
      attr_accessor :total_price

      # The lines that each code covers. Absent when the add-on discounts are off.
      sig { returns(T.nilable(T::Array[Dodopayments::DiscountCoverage])) }
      attr_accessor :discount_coverage

      # The codes that reached `usage_limit` only because unpaid payments hold uses of
      # them. A new customer cannot redeem such a code.
      sig do
        returns(
          T.nilable(
            T::Array[
              Dodopayments::Models::CheckoutSessionPreviewResponse::DiscountHold
            ]
          )
        )
      end
      attr_reader :discount_holds

      sig do
        params(
          discount_holds:
            T::Array[
              Dodopayments::Models::CheckoutSessionPreviewResponse::DiscountHold::OrHash
            ]
        ).void
      end
      attr_writer :discount_holds

      # The renewals of the subscription, one item each time a code ends. Empty for a
      # cart of more than one subscription: `subscriptions` gives the renewals of each
      # one. Absent when the add-on discounts are off.
      sig { returns(T.nilable(T::Array[Dodopayments::FuturePayment])) }
      attr_accessor :future_payments

      # The upcoming billing date for subscriptions, computed relative to now: with a
      # trial it is `now + trial_period_days`, otherwise `now + payment frequency`.
      # `None` for one-time-only carts. This is a preview estimate; the authoritative
      # value is set when the subscription activates. For a cart of more than one
      # subscription, this is the earliest date of the cart. `subscriptions` gives the
      # date of each subscription.
      sig { returns(T.nilable(Time)) }
      attr_accessor :next_billing_date

      # Breakup of recurring payments (None for one-time only)
      sig do
        returns(
          T.nilable(
            Dodopayments::Models::CheckoutSessionPreviewResponse::RecurringBreakup
          )
        )
      end
      attr_reader :recurring_breakup

      sig do
        params(
          recurring_breakup:
            T.nilable(
              Dodopayments::Models::CheckoutSessionPreviewResponse::RecurringBreakup::OrHash
            )
        ).void
      end
      attr_writer :recurring_breakup

      # One entry for each subscription of a cart that holds more than one. Each
      # subscription renews on its own schedule, so the checkout shows each one here.
      sig do
        returns(
          T.nilable(
            T::Array[
              Dodopayments::Models::CheckoutSessionPreviewResponse::Subscription
            ]
          )
        )
      end
      attr_accessor :subscriptions

      # Registered business name from the official registry (EU/GB/AU) when found
      sig { returns(T.nilable(String)) }
      attr_accessor :tax_id_business_name

      # Error message if tax ID validation failed
      sig { returns(T.nilable(String)) }
      attr_accessor :tax_id_err_msg

      # The matched tax ID notation (e.g. "VAT Number", "GSTIN") when valid
      sig { returns(T.nilable(String)) }
      attr_accessor :tax_id_format_name

      # Total tax
      sig { returns(T.nilable(Integer)) }
      attr_accessor :total_tax

      # Per-unit trial amount after discounts, in the price currency's minor units
      # (pre-quantity, pre-tax; see `current_breakup` for the taxed total due today).
      # Only present for a paid trial; `None` for a free trial or no trial. Always
      # `None` for a cart of more than one subscription.
      sig { returns(T.nilable(Integer)) }
      attr_accessor :trial_amount

      # Effective trial duration in days for the subscription line, when there's a trial
      # (free or paid). `None` if no subscription or no trial. Always `None` for a cart
      # of more than one subscription. Read the trial of each subscription from
      # `subscriptions`.
      sig { returns(T.nilable(Integer)) }
      attr_accessor :trial_period_days

      # The quote of a session, and the merchant data that only the preview shows.
      sig do
        params(
          billing_country: Dodopayments::CountryCode::OrSymbol,
          currency: Dodopayments::Currency::OrSymbol,
          current_breakup:
            Dodopayments::Models::CheckoutSessionPreviewResponse::CurrentBreakup::OrHash,
          is_byop: T::Boolean,
          payment_method_required: T::Boolean,
          product_cart:
            T::Array[
              Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart::OrHash
            ],
          total_price: Integer,
          discount_coverage:
            T.nilable(T::Array[Dodopayments::DiscountCoverage::OrHash]),
          discount_holds:
            T::Array[
              Dodopayments::Models::CheckoutSessionPreviewResponse::DiscountHold::OrHash
            ],
          future_payments:
            T.nilable(T::Array[Dodopayments::FuturePayment::OrHash]),
          next_billing_date: T.nilable(Time),
          recurring_breakup:
            T.nilable(
              Dodopayments::Models::CheckoutSessionPreviewResponse::RecurringBreakup::OrHash
            ),
          subscriptions:
            T.nilable(
              T::Array[
                Dodopayments::Models::CheckoutSessionPreviewResponse::Subscription::OrHash
              ]
            ),
          tax_id_business_name: T.nilable(String),
          tax_id_err_msg: T.nilable(String),
          tax_id_format_name: T.nilable(String),
          total_tax: T.nilable(Integer),
          trial_amount: T.nilable(Integer),
          trial_period_days: T.nilable(Integer)
        ).returns(T.attached_class)
      end
      def self.new(
        # Billing country
        billing_country:,
        # Currency in which the calculations were made
        currency:,
        # Breakup of the current payment
        current_breakup:,
        # Whether the payment will be routed through the merchant's own processor (BYOP).
        # True when the session's business has a BYOP route configured for the billing
        # country; in that case the quoted amounts exclude Dodo-computed tax because the
        # merchant is MoR and owns tax.
        is_byop:,
        # False when the customer can confirm this session with no card: a one-time cart
        # whose total due today is 0, or a subscription cart that passes the card-optional
        # gate. True for every other cart.
        payment_method_required:,
        # The total product cart
        product_cart:,
        # Total calculate price of the product cart
        total_price:,
        # The lines that each code covers. Absent when the add-on discounts are off.
        discount_coverage: nil,
        # The codes that reached `usage_limit` only because unpaid payments hold uses of
        # them. A new customer cannot redeem such a code.
        discount_holds: nil,
        # The renewals of the subscription, one item each time a code ends. Empty for a
        # cart of more than one subscription: `subscriptions` gives the renewals of each
        # one. Absent when the add-on discounts are off.
        future_payments: nil,
        # The upcoming billing date for subscriptions, computed relative to now: with a
        # trial it is `now + trial_period_days`, otherwise `now + payment frequency`.
        # `None` for one-time-only carts. This is a preview estimate; the authoritative
        # value is set when the subscription activates. For a cart of more than one
        # subscription, this is the earliest date of the cart. `subscriptions` gives the
        # date of each subscription.
        next_billing_date: nil,
        # Breakup of recurring payments (None for one-time only)
        recurring_breakup: nil,
        # One entry for each subscription of a cart that holds more than one. Each
        # subscription renews on its own schedule, so the checkout shows each one here.
        subscriptions: nil,
        # Registered business name from the official registry (EU/GB/AU) when found
        tax_id_business_name: nil,
        # Error message if tax ID validation failed
        tax_id_err_msg: nil,
        # The matched tax ID notation (e.g. "VAT Number", "GSTIN") when valid
        tax_id_format_name: nil,
        # Total tax
        total_tax: nil,
        # Per-unit trial amount after discounts, in the price currency's minor units
        # (pre-quantity, pre-tax; see `current_breakup` for the taxed total due today).
        # Only present for a paid trial; `None` for a free trial or no trial. Always
        # `None` for a cart of more than one subscription.
        trial_amount: nil,
        # Effective trial duration in days for the subscription line, when there's a trial
        # (free or paid). `None` if no subscription or no trial. Always `None` for a cart
        # of more than one subscription. Read the trial of each subscription from
        # `subscriptions`.
        trial_period_days: nil
      )
      end

      sig do
        override.returns(
          {
            billing_country: Dodopayments::CountryCode::TaggedSymbol,
            currency: Dodopayments::Currency::TaggedSymbol,
            current_breakup:
              Dodopayments::Models::CheckoutSessionPreviewResponse::CurrentBreakup,
            is_byop: T::Boolean,
            payment_method_required: T::Boolean,
            product_cart:
              T::Array[
                Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart
              ],
            total_price: Integer,
            discount_coverage:
              T.nilable(T::Array[Dodopayments::DiscountCoverage]),
            discount_holds:
              T::Array[
                Dodopayments::Models::CheckoutSessionPreviewResponse::DiscountHold
              ],
            future_payments: T.nilable(T::Array[Dodopayments::FuturePayment]),
            next_billing_date: T.nilable(Time),
            recurring_breakup:
              T.nilable(
                Dodopayments::Models::CheckoutSessionPreviewResponse::RecurringBreakup
              ),
            subscriptions:
              T.nilable(
                T::Array[
                  Dodopayments::Models::CheckoutSessionPreviewResponse::Subscription
                ]
              ),
            tax_id_business_name: T.nilable(String),
            tax_id_err_msg: T.nilable(String),
            tax_id_format_name: T.nilable(String),
            total_tax: T.nilable(Integer),
            trial_amount: T.nilable(Integer),
            trial_period_days: T.nilable(Integer)
          }
        )
      end
      def to_hash
      end

      class CurrentBreakup < Dodopayments::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::Models::CheckoutSessionPreviewResponse::CurrentBreakup,
              Dodopayments::Internal::AnyHash
            )
          end

        # Total discount amount
        sig { returns(Integer) }
        attr_accessor :discount

        # Subtotal before discount (pre-tax original prices)
        sig { returns(Integer) }
        attr_accessor :subtotal

        # Total amount to be charged (final amount after all calculations)
        sig { returns(Integer) }
        attr_accessor :total_amount

        # Total tax amount
        sig { returns(T.nilable(Integer)) }
        attr_accessor :tax

        # Breakup of the current payment
        sig do
          params(
            discount: Integer,
            subtotal: Integer,
            total_amount: Integer,
            tax: T.nilable(Integer)
          ).returns(T.attached_class)
        end
        def self.new(
          # Total discount amount
          discount:,
          # Subtotal before discount (pre-tax original prices)
          subtotal:,
          # Total amount to be charged (final amount after all calculations)
          total_amount:,
          # Total tax amount
          tax: nil
        )
        end

        sig do
          override.returns(
            {
              discount: Integer,
              subtotal: Integer,
              total_amount: Integer,
              tax: T.nilable(Integer)
            }
          )
        end
        def to_hash
        end
      end

      class ProductCart < Dodopayments::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart,
              Dodopayments::Internal::AnyHash
            )
          end

        # Credit entitlements that will be granted upon purchase
        sig do
          returns(
            T::Array[
              Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart::CreditEntitlement
            ]
          )
        end
        attr_accessor :credit_entitlements

        # the currency in which the calculatiosn were made
        sig { returns(Dodopayments::Currency::TaggedSymbol) }
        attr_accessor :currency

        # discounted price
        sig { returns(Integer) }
        attr_accessor :discounted_price

        # Whether this is a subscription product (affects tax calculation in breakup)
        sig { returns(T::Boolean) }
        attr_accessor :is_subscription

        sig { returns(T::Boolean) }
        attr_accessor :is_usage_based

        sig do
          returns(
            T::Array[
              Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart::Meter
            ]
          )
        end
        attr_accessor :meters

        # the product currency
        sig { returns(Dodopayments::Currency::TaggedSymbol) }
        attr_accessor :og_currency

        # original price of the product
        sig { returns(Integer) }
        attr_accessor :og_price

        # unique id of the product
        sig { returns(String) }
        attr_accessor :product_id

        # Quanitity
        sig { returns(Integer) }
        attr_accessor :quantity

        # tax category
        sig { returns(Dodopayments::TaxCategory::TaggedSymbol) }
        attr_accessor :tax_category

        # Whether tax is included in the price
        sig { returns(T::Boolean) }
        attr_accessor :tax_inclusive

        # tax rate
        sig { returns(Integer) }
        attr_accessor :tax_rate

        sig do
          returns(
            T.nilable(
              T::Array[
                Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart::Addon
              ]
            )
          )
        end
        attr_accessor :addons

        # The codes that reduce the product line, with the deduction of each code on the
        # line. Absent when the add-on discounts are off.
        sig { returns(T.nilable(T::Array[Dodopayments::AppliedDiscount])) }
        attr_accessor :applied_discounts

        sig { returns(T.nilable(String)) }
        attr_accessor :description

        # Percentage rate (basis points) of the applicable percentage code; null for flat
        # codes (their deduction is `og_price - discounted_price`).
        sig { returns(T.nilable(Integer)) }
        attr_accessor :discount_amount

        # number of cycles the discount will apply
        sig { returns(T.nilable(Integer)) }
        attr_accessor :discount_cycle

        # The monthly equivalent of the yearly unit price after discounts, in minor units
        # of `currency`. Only the hosted checkout sets it, when the business shows yearly
        # plans as monthly. The value is only for display. The order summary shows the
        # amounts that we charge.
        sig { returns(T.nilable(Integer)) }
        attr_accessor :monthly_equivalent

        # name of the product
        sig { returns(T.nilable(String)) }
        attr_accessor :name

        # The saving of all the applied discount codes together, in basis points of the
        # unit price before the codes, rounded down. Null when no code changes the price.
        sig { returns(T.nilable(Integer)) }
        attr_accessor :stacked_discount_bps

        # total tax
        sig { returns(T.nilable(Integer)) }
        attr_accessor :tax

        sig do
          params(
            credit_entitlements:
              T::Array[
                Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart::CreditEntitlement::OrHash
              ],
            currency: Dodopayments::Currency::OrSymbol,
            discounted_price: Integer,
            is_subscription: T::Boolean,
            is_usage_based: T::Boolean,
            meters:
              T::Array[
                Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart::Meter::OrHash
              ],
            og_currency: Dodopayments::Currency::OrSymbol,
            og_price: Integer,
            product_id: String,
            quantity: Integer,
            tax_category: Dodopayments::TaxCategory::OrSymbol,
            tax_inclusive: T::Boolean,
            tax_rate: Integer,
            addons:
              T.nilable(
                T::Array[
                  Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart::Addon::OrHash
                ]
              ),
            applied_discounts:
              T.nilable(T::Array[Dodopayments::AppliedDiscount::OrHash]),
            description: T.nilable(String),
            discount_amount: T.nilable(Integer),
            discount_cycle: T.nilable(Integer),
            monthly_equivalent: T.nilable(Integer),
            name: T.nilable(String),
            stacked_discount_bps: T.nilable(Integer),
            tax: T.nilable(Integer)
          ).returns(T.attached_class)
        end
        def self.new(
          # Credit entitlements that will be granted upon purchase
          credit_entitlements:,
          # the currency in which the calculatiosn were made
          currency:,
          # discounted price
          discounted_price:,
          # Whether this is a subscription product (affects tax calculation in breakup)
          is_subscription:,
          is_usage_based:,
          meters:,
          # the product currency
          og_currency:,
          # original price of the product
          og_price:,
          # unique id of the product
          product_id:,
          # Quanitity
          quantity:,
          # tax category
          tax_category:,
          # Whether tax is included in the price
          tax_inclusive:,
          # tax rate
          tax_rate:,
          addons: nil,
          # The codes that reduce the product line, with the deduction of each code on the
          # line. Absent when the add-on discounts are off.
          applied_discounts: nil,
          description: nil,
          # Percentage rate (basis points) of the applicable percentage code; null for flat
          # codes (their deduction is `og_price - discounted_price`).
          discount_amount: nil,
          # number of cycles the discount will apply
          discount_cycle: nil,
          # The monthly equivalent of the yearly unit price after discounts, in minor units
          # of `currency`. Only the hosted checkout sets it, when the business shows yearly
          # plans as monthly. The value is only for display. The order summary shows the
          # amounts that we charge.
          monthly_equivalent: nil,
          # name of the product
          name: nil,
          # The saving of all the applied discount codes together, in basis points of the
          # unit price before the codes, rounded down. Null when no code changes the price.
          stacked_discount_bps: nil,
          # total tax
          tax: nil
        )
        end

        sig do
          override.returns(
            {
              credit_entitlements:
                T::Array[
                  Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart::CreditEntitlement
                ],
              currency: Dodopayments::Currency::TaggedSymbol,
              discounted_price: Integer,
              is_subscription: T::Boolean,
              is_usage_based: T::Boolean,
              meters:
                T::Array[
                  Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart::Meter
                ],
              og_currency: Dodopayments::Currency::TaggedSymbol,
              og_price: Integer,
              product_id: String,
              quantity: Integer,
              tax_category: Dodopayments::TaxCategory::TaggedSymbol,
              tax_inclusive: T::Boolean,
              tax_rate: Integer,
              addons:
                T.nilable(
                  T::Array[
                    Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart::Addon
                  ]
                ),
              applied_discounts:
                T.nilable(T::Array[Dodopayments::AppliedDiscount]),
              description: T.nilable(String),
              discount_amount: T.nilable(Integer),
              discount_cycle: T.nilable(Integer),
              monthly_equivalent: T.nilable(Integer),
              name: T.nilable(String),
              stacked_discount_bps: T.nilable(Integer),
              tax: T.nilable(Integer)
            }
          )
        end
        def to_hash
        end

        class CreditEntitlement < Dodopayments::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart::CreditEntitlement,
                Dodopayments::Internal::AnyHash
              )
            end

          # ID of the credit entitlement
          sig { returns(String) }
          attr_accessor :credit_entitlement_id

          # Name of the credit entitlement
          sig { returns(String) }
          attr_accessor :credit_entitlement_name

          # Unit label (e.g. "API Calls", "Tokens")
          sig { returns(String) }
          attr_accessor :credit_entitlement_unit

          # Number of credits granted
          sig { returns(String) }
          attr_accessor :credits_amount

          # Price of each credit used beyond the balance. Null when overage is not billed.
          sig do
            returns(
              T.nilable(
                Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart::CreditEntitlement::Overage
              )
            )
          end
          attr_reader :overage

          sig do
            params(
              overage:
                T.nilable(
                  Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart::CreditEntitlement::Overage::OrHash
                )
            ).void
          end
          attr_writer :overage

          # Minimal credit entitlement info shown at checkout — what credits the customer
          # will receive
          sig do
            params(
              credit_entitlement_id: String,
              credit_entitlement_name: String,
              credit_entitlement_unit: String,
              credits_amount: String,
              overage:
                T.nilable(
                  Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart::CreditEntitlement::Overage::OrHash
                )
            ).returns(T.attached_class)
          end
          def self.new(
            # ID of the credit entitlement
            credit_entitlement_id:,
            # Name of the credit entitlement
            credit_entitlement_name:,
            # Unit label (e.g. "API Calls", "Tokens")
            credit_entitlement_unit:,
            # Number of credits granted
            credits_amount:,
            # Price of each credit used beyond the balance. Null when overage is not billed.
            overage: nil
          )
          end

          sig do
            override.returns(
              {
                credit_entitlement_id: String,
                credit_entitlement_name: String,
                credit_entitlement_unit: String,
                credits_amount: String,
                overage:
                  T.nilable(
                    Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart::CreditEntitlement::Overage
                  )
              }
            )
          end
          def to_hash
          end

          class Overage < Dodopayments::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart::CreditEntitlement::Overage,
                  Dodopayments::Internal::AnyHash
                )
              end

            sig { returns(Dodopayments::Currency::TaggedSymbol) }
            attr_accessor :currency

            # Price of one credit, in the lowest denomination of `currency`
            sig { returns(String) }
            attr_accessor :price_per_unit

            # Price of each credit used beyond the balance. Null when overage is not billed.
            sig do
              params(
                currency: Dodopayments::Currency::OrSymbol,
                price_per_unit: String
              ).returns(T.attached_class)
            end
            def self.new(
              currency:,
              # Price of one credit, in the lowest denomination of `currency`
              price_per_unit:
            )
            end

            sig do
              override.returns(
                {
                  currency: Dodopayments::Currency::TaggedSymbol,
                  price_per_unit: String
                }
              )
            end
            def to_hash
            end
          end
        end

        class Meter < Dodopayments::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart::Meter,
                Dodopayments::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :measurement_unit

          sig { returns(String) }
          attr_accessor :name

          sig { returns(String) }
          attr_accessor :price_per_unit

          # The credit entitlement that the usage draws from. Null when the meter bills in
          # money.
          sig { returns(T.nilable(String)) }
          attr_accessor :credit_entitlement_id

          sig { returns(T.nilable(String)) }
          attr_accessor :description

          sig { returns(T.nilable(Integer)) }
          attr_accessor :free_threshold

          # Number of meter units that use one credit
          sig { returns(T.nilable(String)) }
          attr_accessor :meter_units_per_credit

          sig do
            params(
              measurement_unit: String,
              name: String,
              price_per_unit: String,
              credit_entitlement_id: T.nilable(String),
              description: T.nilable(String),
              free_threshold: T.nilable(Integer),
              meter_units_per_credit: T.nilable(String)
            ).returns(T.attached_class)
          end
          def self.new(
            measurement_unit:,
            name:,
            price_per_unit:,
            # The credit entitlement that the usage draws from. Null when the meter bills in
            # money.
            credit_entitlement_id: nil,
            description: nil,
            free_threshold: nil,
            # Number of meter units that use one credit
            meter_units_per_credit: nil
          )
          end

          sig do
            override.returns(
              {
                measurement_unit: String,
                name: String,
                price_per_unit: String,
                credit_entitlement_id: T.nilable(String),
                description: T.nilable(String),
                free_threshold: T.nilable(Integer),
                meter_units_per_credit: T.nilable(String)
              }
            )
          end
          def to_hash
          end
        end

        class Addon < Dodopayments::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart::Addon,
                Dodopayments::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :addon_id

          sig { returns(Dodopayments::Currency::TaggedSymbol) }
          attr_accessor :currency

          sig { returns(Integer) }
          attr_accessor :discounted_price

          # True when one more unit of this addon puts the cart above the cart value limit
          # of the business. False when the limit does not apply to the business.
          sig { returns(T::Boolean) }
          attr_accessor :max_quantity_reached

          sig { returns(String) }
          attr_accessor :name

          sig { returns(Dodopayments::Currency::TaggedSymbol) }
          attr_accessor :og_currency

          sig { returns(Integer) }
          attr_accessor :og_price

          # The pricing model of the addon.
          sig { returns(Dodopayments::AddonPricingModel::TaggedSymbol) }
          attr_accessor :pricing_model

          sig { returns(Integer) }
          attr_accessor :quantity

          # Per-unit price in `currency`, converted and adaptive-priced but pre-tax and
          # pre-discount (both depend on quantity and the rest of the cart). Set even when
          # `quantity` is 0, so the checkout page can price the addon before the buyer has
          # selected any.
          sig { returns(Integer) }
          attr_accessor :single_quantity_price

          # Represents the different categories of taxation applicable to various products
          # and services.
          sig { returns(Dodopayments::TaxCategory::TaggedSymbol) }
          attr_accessor :tax_category

          sig { returns(T::Boolean) }
          attr_accessor :tax_inclusive

          sig { returns(Integer) }
          attr_accessor :tax_rate

          # The codes that reduce this add-on line, with the deduction of each code on the
          # line. Absent when the add-on discounts are off.
          sig { returns(T.nilable(T::Array[Dodopayments::AppliedDiscount])) }
          attr_accessor :applied_discounts

          # The trial end, when the add-on bills from the trial end: an At trial end add-on
          # of a subscription in a trial. Absent in each other case.
          sig { returns(T.nilable(Time)) }
          attr_accessor :billing_starts_at

          sig { returns(T.nilable(String)) }
          attr_accessor :description

          # Percentage rate (basis points) of the applicable percentage code; null for flat
          # codes (their deduction is `og_price - discounted_price`).
          sig { returns(T.nilable(Integer)) }
          attr_accessor :discount_amount

          # The tiers that set the line price, in the addon currency. Absent for a flat
          # addon.
          sig { returns(T.nilable(Dodopayments::PriceBreakdown)) }
          attr_reader :price_breakdown

          sig do
            params(
              price_breakdown: T.nilable(Dodopayments::PriceBreakdown::OrHash)
            ).void
          end
          attr_writer :price_breakdown

          sig { returns(T.nilable(Integer)) }
          attr_accessor :tax

          sig do
            params(
              addon_id: String,
              currency: Dodopayments::Currency::OrSymbol,
              discounted_price: Integer,
              max_quantity_reached: T::Boolean,
              name: String,
              og_currency: Dodopayments::Currency::OrSymbol,
              og_price: Integer,
              pricing_model: Dodopayments::AddonPricingModel::OrSymbol,
              quantity: Integer,
              single_quantity_price: Integer,
              tax_category: Dodopayments::TaxCategory::OrSymbol,
              tax_inclusive: T::Boolean,
              tax_rate: Integer,
              applied_discounts:
                T.nilable(T::Array[Dodopayments::AppliedDiscount::OrHash]),
              billing_starts_at: T.nilable(Time),
              description: T.nilable(String),
              discount_amount: T.nilable(Integer),
              price_breakdown: T.nilable(Dodopayments::PriceBreakdown::OrHash),
              tax: T.nilable(Integer)
            ).returns(T.attached_class)
          end
          def self.new(
            addon_id:,
            currency:,
            discounted_price:,
            # True when one more unit of this addon puts the cart above the cart value limit
            # of the business. False when the limit does not apply to the business.
            max_quantity_reached:,
            name:,
            og_currency:,
            og_price:,
            # The pricing model of the addon.
            pricing_model:,
            quantity:,
            # Per-unit price in `currency`, converted and adaptive-priced but pre-tax and
            # pre-discount (both depend on quantity and the rest of the cart). Set even when
            # `quantity` is 0, so the checkout page can price the addon before the buyer has
            # selected any.
            single_quantity_price:,
            # Represents the different categories of taxation applicable to various products
            # and services.
            tax_category:,
            tax_inclusive:,
            tax_rate:,
            # The codes that reduce this add-on line, with the deduction of each code on the
            # line. Absent when the add-on discounts are off.
            applied_discounts: nil,
            # The trial end, when the add-on bills from the trial end: an At trial end add-on
            # of a subscription in a trial. Absent in each other case.
            billing_starts_at: nil,
            description: nil,
            # Percentage rate (basis points) of the applicable percentage code; null for flat
            # codes (their deduction is `og_price - discounted_price`).
            discount_amount: nil,
            # The tiers that set the line price, in the addon currency. Absent for a flat
            # addon.
            price_breakdown: nil,
            tax: nil
          )
          end

          sig do
            override.returns(
              {
                addon_id: String,
                currency: Dodopayments::Currency::TaggedSymbol,
                discounted_price: Integer,
                max_quantity_reached: T::Boolean,
                name: String,
                og_currency: Dodopayments::Currency::TaggedSymbol,
                og_price: Integer,
                pricing_model: Dodopayments::AddonPricingModel::TaggedSymbol,
                quantity: Integer,
                single_quantity_price: Integer,
                tax_category: Dodopayments::TaxCategory::TaggedSymbol,
                tax_inclusive: T::Boolean,
                tax_rate: Integer,
                applied_discounts:
                  T.nilable(T::Array[Dodopayments::AppliedDiscount]),
                billing_starts_at: T.nilable(Time),
                description: T.nilable(String),
                discount_amount: T.nilable(Integer),
                price_breakdown: T.nilable(Dodopayments::PriceBreakdown),
                tax: T.nilable(Integer)
              }
            )
          end
          def to_hash
          end
        end
      end

      class DiscountHold < Dodopayments::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::Models::CheckoutSessionPreviewResponse::DiscountHold,
              Dodopayments::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :code

        sig { returns(String) }
        attr_accessor :discount_id

        # The uses that unpaid payments and open invoices hold now.
        sig { returns(Integer) }
        attr_accessor :times_reserved

        sig { returns(Integer) }
        attr_accessor :times_used

        sig { returns(Integer) }
        attr_accessor :usage_limit

        # A discount code that holds of unpaid payments fill.
        sig do
          params(
            code: String,
            discount_id: String,
            times_reserved: Integer,
            times_used: Integer,
            usage_limit: Integer
          ).returns(T.attached_class)
        end
        def self.new(
          code:,
          discount_id:,
          # The uses that unpaid payments and open invoices hold now.
          times_reserved:,
          times_used:,
          usage_limit:
        )
        end

        sig do
          override.returns(
            {
              code: String,
              discount_id: String,
              times_reserved: Integer,
              times_used: Integer,
              usage_limit: Integer
            }
          )
        end
        def to_hash
        end
      end

      class RecurringBreakup < Dodopayments::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::Models::CheckoutSessionPreviewResponse::RecurringBreakup,
              Dodopayments::Internal::AnyHash
            )
          end

        # Total discount amount
        sig { returns(Integer) }
        attr_accessor :discount

        # Subtotal before discount (pre-tax original prices)
        sig { returns(Integer) }
        attr_accessor :subtotal

        # Total recurring amount including tax
        sig { returns(Integer) }
        attr_accessor :total_amount

        # Total tax on recurring payments
        sig { returns(T.nilable(Integer)) }
        attr_accessor :tax

        # Breakup of recurring payments (None for one-time only)
        sig do
          params(
            discount: Integer,
            subtotal: Integer,
            total_amount: Integer,
            tax: T.nilable(Integer)
          ).returns(T.attached_class)
        end
        def self.new(
          # Total discount amount
          discount:,
          # Subtotal before discount (pre-tax original prices)
          subtotal:,
          # Total recurring amount including tax
          total_amount:,
          # Total tax on recurring payments
          tax: nil
        )
        end

        sig do
          override.returns(
            {
              discount: Integer,
              subtotal: Integer,
              total_amount: Integer,
              tax: T.nilable(Integer)
            }
          )
        end
        def to_hash
        end
      end

      class Subscription < Dodopayments::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::Models::CheckoutSessionPreviewResponse::Subscription,
              Dodopayments::Internal::AnyHash
            )
          end

        # The amount this subscription charges today, including tax.
        sig { returns(Integer) }
        attr_accessor :amount_due_now

        # The subscription product.
        sig { returns(String) }
        attr_accessor :product_id

        # The amount of each renewal, including tax.
        sig { returns(Integer) }
        attr_accessor :recurring_amount

        # The lines of this subscription that each code covers. Absent when the add-on
        # discounts are off.
        sig { returns(T.nilable(T::Array[Dodopayments::DiscountCoverage])) }
        attr_accessor :discount_coverage

        # The renewals of this subscription, one item each time a code ends. Absent when
        # the add-on discounts are off.
        sig { returns(T.nilable(T::Array[Dodopayments::FuturePayment])) }
        attr_accessor :future_payments

        # A preview of the first renewal date. The date is set when the subscription
        # activates.
        sig { returns(T.nilable(Time)) }
        attr_accessor :next_billing_date

        # The tax in `recurring_amount`.
        sig { returns(T.nilable(Integer)) }
        attr_accessor :recurring_tax

        # The tax in `amount_due_now`.
        sig { returns(T.nilable(Integer)) }
        attr_accessor :tax_due_now

        # The trial duration in days. `None` when the subscription has no trial.
        sig { returns(T.nilable(Integer)) }
        attr_accessor :trial_period_days

        # The quote of one subscription in a cart of several.
        sig do
          params(
            amount_due_now: Integer,
            product_id: String,
            recurring_amount: Integer,
            discount_coverage:
              T.nilable(T::Array[Dodopayments::DiscountCoverage::OrHash]),
            future_payments:
              T.nilable(T::Array[Dodopayments::FuturePayment::OrHash]),
            next_billing_date: T.nilable(Time),
            recurring_tax: T.nilable(Integer),
            tax_due_now: T.nilable(Integer),
            trial_period_days: T.nilable(Integer)
          ).returns(T.attached_class)
        end
        def self.new(
          # The amount this subscription charges today, including tax.
          amount_due_now:,
          # The subscription product.
          product_id:,
          # The amount of each renewal, including tax.
          recurring_amount:,
          # The lines of this subscription that each code covers. Absent when the add-on
          # discounts are off.
          discount_coverage: nil,
          # The renewals of this subscription, one item each time a code ends. Absent when
          # the add-on discounts are off.
          future_payments: nil,
          # A preview of the first renewal date. The date is set when the subscription
          # activates.
          next_billing_date: nil,
          # The tax in `recurring_amount`.
          recurring_tax: nil,
          # The tax in `amount_due_now`.
          tax_due_now: nil,
          # The trial duration in days. `None` when the subscription has no trial.
          trial_period_days: nil
        )
        end

        sig do
          override.returns(
            {
              amount_due_now: Integer,
              product_id: String,
              recurring_amount: Integer,
              discount_coverage:
                T.nilable(T::Array[Dodopayments::DiscountCoverage]),
              future_payments: T.nilable(T::Array[Dodopayments::FuturePayment]),
              next_billing_date: T.nilable(Time),
              recurring_tax: T.nilable(Integer),
              tax_due_now: T.nilable(Integer),
              trial_period_days: T.nilable(Integer)
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end

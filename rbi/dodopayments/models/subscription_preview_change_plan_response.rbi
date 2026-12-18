# typed: strong

module Dodopayments
  module Models
    class SubscriptionPreviewChangePlanResponse < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::Models::SubscriptionPreviewChangePlanResponse,
            Dodopayments::Internal::AnyHash
          )
        end

      sig do
        returns(
          Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge
        )
      end
      attr_reader :immediate_charge

      sig do
        params(
          immediate_charge:
            Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge::OrHash
        ).void
      end
      attr_writer :immediate_charge

      # Response struct representing subscription details
      sig { returns(Dodopayments::Subscription) }
      attr_reader :new_plan

      sig { params(new_plan: Dodopayments::Subscription::OrHash).void }
      attr_writer :new_plan

      # The renewals of the new plan, one item each time a code ends. Absent when the
      # add-on discounts are off.
      sig { returns(T.nilable(T::Array[Dodopayments::FuturePayment])) }
      attr_accessor :future_payments

      sig do
        params(
          immediate_charge:
            Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge::OrHash,
          new_plan: Dodopayments::Subscription::OrHash,
          future_payments:
            T.nilable(T::Array[Dodopayments::FuturePayment::OrHash])
        ).returns(T.attached_class)
      end
      def self.new(
        immediate_charge:,
        # Response struct representing subscription details
        new_plan:,
        # The renewals of the new plan, one item each time a code ends. Absent when the
        # add-on discounts are off.
        future_payments: nil
      )
      end

      sig do
        override.returns(
          {
            immediate_charge:
              Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge,
            new_plan: Dodopayments::Subscription,
            future_payments: T.nilable(T::Array[Dodopayments::FuturePayment])
          }
        )
      end
      def to_hash
      end

      class ImmediateCharge < Dodopayments::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge,
              Dodopayments::Internal::AnyHash
            )
          end

        # When the plan change will be effective
        sig { returns(Time) }
        attr_accessor :effective_at

        sig do
          returns(
            T::Array[
              Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge::LineItem::Variants
            ]
          )
        end
        attr_accessor :line_items

        sig do
          returns(
            Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge::Summary
          )
        end
        attr_reader :summary

        sig do
          params(
            summary:
              Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge::Summary::OrHash
          ).void
        end
        attr_writer :summary

        sig do
          params(
            effective_at: Time,
            line_items:
              T::Array[
                T.any(
                  Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge::LineItem::Subscription::OrHash,
                  Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge::LineItem::Addon::OrHash,
                  Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge::LineItem::Meter::OrHash
                )
              ],
            summary:
              Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge::Summary::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # When the plan change will be effective
          effective_at:,
          line_items:,
          summary:
        )
        end

        sig do
          override.returns(
            {
              effective_at: Time,
              line_items:
                T::Array[
                  Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge::LineItem::Variants
                ],
              summary:
                Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge::Summary
            }
          )
        end
        def to_hash
        end

        module LineItem
          extend Dodopayments::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge::LineItem::Subscription,
                Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge::LineItem::Addon,
                Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge::LineItem::Meter
              )
            end

          class Subscription < Dodopayments::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge::LineItem::Subscription,
                  Dodopayments::Internal::AnyHash
                )
              end

            sig { returns(String) }
            attr_accessor :id

            sig { returns(Dodopayments::Currency::TaggedSymbol) }
            attr_accessor :currency

            sig { returns(String) }
            attr_accessor :product_id

            sig { returns(Float) }
            attr_accessor :proration_factor

            sig { returns(Integer) }
            attr_accessor :quantity

            sig { returns(T::Boolean) }
            attr_accessor :tax_inclusive

            sig { returns(Symbol) }
            attr_accessor :type

            sig { returns(Integer) }
            attr_accessor :unit_price

            sig { returns(T.nilable(String)) }
            attr_accessor :description

            sig { returns(T.nilable(String)) }
            attr_accessor :name

            sig { returns(T.nilable(Integer)) }
            attr_accessor :tax

            sig { returns(T.nilable(Float)) }
            attr_accessor :tax_rate

            sig do
              params(
                id: String,
                currency: Dodopayments::Currency::OrSymbol,
                product_id: String,
                proration_factor: Float,
                quantity: Integer,
                tax_inclusive: T::Boolean,
                unit_price: Integer,
                description: T.nilable(String),
                name: T.nilable(String),
                tax: T.nilable(Integer),
                tax_rate: T.nilable(Float),
                type: Symbol
              ).returns(T.attached_class)
            end
            def self.new(
              id:,
              currency:,
              product_id:,
              proration_factor:,
              quantity:,
              tax_inclusive:,
              unit_price:,
              description: nil,
              name: nil,
              tax: nil,
              tax_rate: nil,
              type: :subscription
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  currency: Dodopayments::Currency::TaggedSymbol,
                  product_id: String,
                  proration_factor: Float,
                  quantity: Integer,
                  tax_inclusive: T::Boolean,
                  type: Symbol,
                  unit_price: Integer,
                  description: T.nilable(String),
                  name: T.nilable(String),
                  tax: T.nilable(Integer),
                  tax_rate: T.nilable(Float)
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
                  Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge::LineItem::Addon,
                  Dodopayments::Internal::AnyHash
                )
              end

            sig { returns(String) }
            attr_accessor :id

            sig { returns(Dodopayments::Currency::TaggedSymbol) }
            attr_accessor :currency

            sig { returns(String) }
            attr_accessor :name

            # The pricing model of the addon line.
            sig { returns(Dodopayments::AddonPricingModel::TaggedSymbol) }
            attr_accessor :pricing_model

            sig { returns(Float) }
            attr_accessor :proration_factor

            sig { returns(Integer) }
            attr_accessor :quantity

            # Represents the different categories of taxation applicable to various products
            # and services.
            sig { returns(Dodopayments::TaxCategory::TaggedSymbol) }
            attr_accessor :tax_category

            sig { returns(T::Boolean) }
            attr_accessor :tax_inclusive

            sig { returns(Float) }
            attr_accessor :tax_rate

            sig { returns(Symbol) }
            attr_accessor :type

            sig { returns(Integer) }
            attr_accessor :unit_price

            sig { returns(T.nilable(String)) }
            attr_accessor :description

            # The amount of the line in `currency` minor units, before `proration_factor`.
            # Like `unit_price`, it includes the tax when `tax_inclusive` is true. `tax` holds
            # the tax of the line. `unit_price` is rounded, so `unit_price` times `quantity`
            # can differ from this value.
            sig { returns(T.nilable(Integer)) }
            attr_accessor :line_total

            # The tiers that set the line price, in the addon currency. Absent for a flat
            # addon. `unit_price` of a graduated addon is an average.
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
                id: String,
                currency: Dodopayments::Currency::OrSymbol,
                name: String,
                pricing_model: Dodopayments::AddonPricingModel::OrSymbol,
                proration_factor: Float,
                quantity: Integer,
                tax_category: Dodopayments::TaxCategory::OrSymbol,
                tax_inclusive: T::Boolean,
                tax_rate: Float,
                unit_price: Integer,
                description: T.nilable(String),
                line_total: T.nilable(Integer),
                price_breakdown:
                  T.nilable(Dodopayments::PriceBreakdown::OrHash),
                tax: T.nilable(Integer),
                type: Symbol
              ).returns(T.attached_class)
            end
            def self.new(
              id:,
              currency:,
              name:,
              # The pricing model of the addon line.
              pricing_model:,
              proration_factor:,
              quantity:,
              # Represents the different categories of taxation applicable to various products
              # and services.
              tax_category:,
              tax_inclusive:,
              tax_rate:,
              unit_price:,
              description: nil,
              # The amount of the line in `currency` minor units, before `proration_factor`.
              # Like `unit_price`, it includes the tax when `tax_inclusive` is true. `tax` holds
              # the tax of the line. `unit_price` is rounded, so `unit_price` times `quantity`
              # can differ from this value.
              line_total: nil,
              # The tiers that set the line price, in the addon currency. Absent for a flat
              # addon. `unit_price` of a graduated addon is an average.
              price_breakdown: nil,
              tax: nil,
              type: :addon
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  currency: Dodopayments::Currency::TaggedSymbol,
                  name: String,
                  pricing_model: Dodopayments::AddonPricingModel::TaggedSymbol,
                  proration_factor: Float,
                  quantity: Integer,
                  tax_category: Dodopayments::TaxCategory::TaggedSymbol,
                  tax_inclusive: T::Boolean,
                  tax_rate: Float,
                  type: Symbol,
                  unit_price: Integer,
                  description: T.nilable(String),
                  line_total: T.nilable(Integer),
                  price_breakdown: T.nilable(Dodopayments::PriceBreakdown),
                  tax: T.nilable(Integer)
                }
              )
            end
            def to_hash
            end
          end

          class Meter < Dodopayments::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge::LineItem::Meter,
                  Dodopayments::Internal::AnyHash
                )
              end

            sig { returns(String) }
            attr_accessor :id

            sig { returns(String) }
            attr_accessor :chargeable_units

            sig { returns(Dodopayments::Currency::TaggedSymbol) }
            attr_accessor :currency

            sig { returns(Integer) }
            attr_accessor :free_threshold

            sig { returns(String) }
            attr_accessor :name

            sig { returns(String) }
            attr_accessor :price_per_unit

            sig { returns(Integer) }
            attr_accessor :subtotal

            sig { returns(T::Boolean) }
            attr_accessor :tax_inclusive

            sig { returns(Float) }
            attr_accessor :tax_rate

            sig { returns(Symbol) }
            attr_accessor :type

            sig { returns(String) }
            attr_accessor :units_consumed

            sig { returns(T.nilable(String)) }
            attr_accessor :description

            sig { returns(T.nilable(Integer)) }
            attr_accessor :tax

            sig do
              params(
                id: String,
                chargeable_units: String,
                currency: Dodopayments::Currency::OrSymbol,
                free_threshold: Integer,
                name: String,
                price_per_unit: String,
                subtotal: Integer,
                tax_inclusive: T::Boolean,
                tax_rate: Float,
                units_consumed: String,
                description: T.nilable(String),
                tax: T.nilable(Integer),
                type: Symbol
              ).returns(T.attached_class)
            end
            def self.new(
              id:,
              chargeable_units:,
              currency:,
              free_threshold:,
              name:,
              price_per_unit:,
              subtotal:,
              tax_inclusive:,
              tax_rate:,
              units_consumed:,
              description: nil,
              tax: nil,
              type: :meter
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  chargeable_units: String,
                  currency: Dodopayments::Currency::TaggedSymbol,
                  free_threshold: Integer,
                  name: String,
                  price_per_unit: String,
                  subtotal: Integer,
                  tax_inclusive: T::Boolean,
                  tax_rate: Float,
                  type: Symbol,
                  units_consumed: String,
                  description: T.nilable(String),
                  tax: T.nilable(Integer)
                }
              )
            end
            def to_hash
            end
          end

          sig do
            override.returns(
              T::Array[
                Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge::LineItem::Variants
              ]
            )
          end
          def self.variants
          end
        end

        class Summary < Dodopayments::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge::Summary,
                Dodopayments::Internal::AnyHash
              )
            end

          sig { returns(Dodopayments::Currency::TaggedSymbol) }
          attr_accessor :currency

          # Net credit movement in the smallest unit of `customer_credits_currency` (e.g.
          # cents). Read `customer_credits_currency` for the currency. It can differ from
          # `currency`. **Negative** – credits were deducted from the customer's balance to
          # offset the charge (typical on upgrades). **Positive** – credits were added to
          # the customer's balance, either from a downgrade proration refund or from
          # topping-up the wallet to meet a gateway minimum-charge threshold. **Zero** – no
          # credit movement occurred.
          sig { returns(Integer) }
          attr_accessor :customer_credits

          # This field gives the currency of `customer_credits`. The credit wallet uses the
          # subscription currency.
          sig { returns(Dodopayments::Currency::TaggedSymbol) }
          attr_accessor :customer_credits_currency

          sig { returns(Integer) }
          attr_accessor :settlement_amount

          sig { returns(Dodopayments::Currency::TaggedSymbol) }
          attr_accessor :settlement_currency

          sig { returns(Integer) }
          attr_accessor :total_amount

          sig { returns(T.nilable(Integer)) }
          attr_accessor :settlement_tax

          sig { returns(T.nilable(Integer)) }
          attr_accessor :tax

          sig do
            params(
              currency: Dodopayments::Currency::OrSymbol,
              customer_credits: Integer,
              customer_credits_currency: Dodopayments::Currency::OrSymbol,
              settlement_amount: Integer,
              settlement_currency: Dodopayments::Currency::OrSymbol,
              total_amount: Integer,
              settlement_tax: T.nilable(Integer),
              tax: T.nilable(Integer)
            ).returns(T.attached_class)
          end
          def self.new(
            currency:,
            # Net credit movement in the smallest unit of `customer_credits_currency` (e.g.
            # cents). Read `customer_credits_currency` for the currency. It can differ from
            # `currency`. **Negative** – credits were deducted from the customer's balance to
            # offset the charge (typical on upgrades). **Positive** – credits were added to
            # the customer's balance, either from a downgrade proration refund or from
            # topping-up the wallet to meet a gateway minimum-charge threshold. **Zero** – no
            # credit movement occurred.
            customer_credits:,
            # This field gives the currency of `customer_credits`. The credit wallet uses the
            # subscription currency.
            customer_credits_currency:,
            settlement_amount:,
            settlement_currency:,
            total_amount:,
            settlement_tax: nil,
            tax: nil
          )
          end

          sig do
            override.returns(
              {
                currency: Dodopayments::Currency::TaggedSymbol,
                customer_credits: Integer,
                customer_credits_currency: Dodopayments::Currency::TaggedSymbol,
                settlement_amount: Integer,
                settlement_currency: Dodopayments::Currency::TaggedSymbol,
                total_amount: Integer,
                settlement_tax: T.nilable(Integer),
                tax: T.nilable(Integer)
              }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end

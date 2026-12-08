# typed: strong

module Dodopayments
  module Models
    class SubscriptionCreateResponse < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::Models::SubscriptionCreateResponse,
            Dodopayments::Internal::AnyHash
          )
        end

      # Addons associated with this subscription
      sig { returns(T::Array[Dodopayments::AddonCartResponseItem]) }
      attr_accessor :addons

      # Customer details associated with this subscription
      sig { returns(Dodopayments::CustomerLimitedDetails) }
      attr_reader :customer

      sig do
        params(customer: Dodopayments::CustomerLimitedDetails::OrHash).void
      end
      attr_writer :customer

      # Additional metadata associated with the subscription
      sig { returns(T::Hash[Symbol, Dodopayments::MetadataItem::Variants]) }
      attr_accessor :metadata

      # First payment id for the subscription
      sig { returns(String) }
      attr_accessor :payment_id

      # False when the customer can start this subscription with no card. True for every
      # other subscription.
      sig { returns(T::Boolean) }
      attr_accessor :payment_method_required

      # Tax will be added to the amount and charged to the customer on each billing
      # cycle
      sig { returns(Integer) }
      attr_accessor :recurring_pre_tax_amount

      # Unique identifier for the subscription
      sig { returns(String) }
      attr_accessor :subscription_id

      # Client secret used to load Dodo checkout SDK NOTE : Dodo checkout SDK will be
      # coming soon
      sig { returns(T.nilable(String)) }
      attr_accessor :client_secret

      # DEPRECATED: Use discount_ids instead. Returns the first discount's ID if
      # present.
      sig { returns(T.nilable(String)) }
      attr_accessor :discount_id

      # All stacked discount IDs applied, in order of application
      sig { returns(T.nilable(T::Array[String])) }
      attr_accessor :discount_ids

      # Expiry timestamp of the payment link
      sig { returns(T.nilable(Time)) }
      attr_accessor :expires_on

      # One time products associated with the purchase of subscription
      sig do
        returns(
          T.nilable(
            T::Array[
              Dodopayments::Models::SubscriptionCreateResponse::OneTimeProductCart
            ]
          )
        )
      end
      attr_accessor :one_time_product_cart

      # URL to checkout page
      sig { returns(T.nilable(String)) }
      attr_accessor :payment_link

      # Per-unit trial amount after discounts, in the price currency's minor units
      # (pre-quantity, pre-tax). Null for a free trial or no trial.
      sig { returns(T.nilable(Integer)) }
      attr_accessor :trial_amount

      sig do
        params(
          addons: T::Array[Dodopayments::AddonCartResponseItem::OrHash],
          customer: Dodopayments::CustomerLimitedDetails::OrHash,
          metadata: T::Hash[Symbol, Dodopayments::MetadataItem::Variants],
          payment_id: String,
          payment_method_required: T::Boolean,
          recurring_pre_tax_amount: Integer,
          subscription_id: String,
          client_secret: T.nilable(String),
          discount_id: T.nilable(String),
          discount_ids: T.nilable(T::Array[String]),
          expires_on: T.nilable(Time),
          one_time_product_cart:
            T.nilable(
              T::Array[
                Dodopayments::Models::SubscriptionCreateResponse::OneTimeProductCart::OrHash
              ]
            ),
          payment_link: T.nilable(String),
          trial_amount: T.nilable(Integer)
        ).returns(T.attached_class)
      end
      def self.new(
        # Addons associated with this subscription
        addons:,
        # Customer details associated with this subscription
        customer:,
        # Additional metadata associated with the subscription
        metadata:,
        # First payment id for the subscription
        payment_id:,
        # False when the customer can start this subscription with no card. True for every
        # other subscription.
        payment_method_required:,
        # Tax will be added to the amount and charged to the customer on each billing
        # cycle
        recurring_pre_tax_amount:,
        # Unique identifier for the subscription
        subscription_id:,
        # Client secret used to load Dodo checkout SDK NOTE : Dodo checkout SDK will be
        # coming soon
        client_secret: nil,
        # DEPRECATED: Use discount_ids instead. Returns the first discount's ID if
        # present.
        discount_id: nil,
        # All stacked discount IDs applied, in order of application
        discount_ids: nil,
        # Expiry timestamp of the payment link
        expires_on: nil,
        # One time products associated with the purchase of subscription
        one_time_product_cart: nil,
        # URL to checkout page
        payment_link: nil,
        # Per-unit trial amount after discounts, in the price currency's minor units
        # (pre-quantity, pre-tax). Null for a free trial or no trial.
        trial_amount: nil
      )
      end

      sig do
        override.returns(
          {
            addons: T::Array[Dodopayments::AddonCartResponseItem],
            customer: Dodopayments::CustomerLimitedDetails,
            metadata: T::Hash[Symbol, Dodopayments::MetadataItem::Variants],
            payment_id: String,
            payment_method_required: T::Boolean,
            recurring_pre_tax_amount: Integer,
            subscription_id: String,
            client_secret: T.nilable(String),
            discount_id: T.nilable(String),
            discount_ids: T.nilable(T::Array[String]),
            expires_on: T.nilable(Time),
            one_time_product_cart:
              T.nilable(
                T::Array[
                  Dodopayments::Models::SubscriptionCreateResponse::OneTimeProductCart
                ]
              ),
            payment_link: T.nilable(String),
            trial_amount: T.nilable(Integer)
          }
        )
      end
      def to_hash
      end

      class OneTimeProductCart < Dodopayments::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::Models::SubscriptionCreateResponse::OneTimeProductCart,
              Dodopayments::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :product_id

        sig { returns(Integer) }
        attr_accessor :quantity

        # The add-ons of this product line. Empty when the line has no add-ons.
        sig do
          returns(T.nilable(T::Array[Dodopayments::AddonCartResponseItem]))
        end
        attr_reader :addons

        sig do
          params(
            addons: T::Array[Dodopayments::AddonCartResponseItem::OrHash]
          ).void
        end
        attr_writer :addons

        sig do
          params(
            product_id: String,
            quantity: Integer,
            addons: T::Array[Dodopayments::AddonCartResponseItem::OrHash]
          ).returns(T.attached_class)
        end
        def self.new(
          product_id:,
          quantity:,
          # The add-ons of this product line. Empty when the line has no add-ons.
          addons: nil
        )
        end

        sig do
          override.returns(
            {
              product_id: String,
              quantity: Integer,
              addons: T::Array[Dodopayments::AddonCartResponseItem]
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end

# typed: strong

module Dodopayments
  module Models
    class AddonResponse < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Dodopayments::AddonResponse, Dodopayments::Internal::AnyHash)
        end

      # id of the Addon
      sig { returns(String) }
      attr_accessor :id

      # Unique identifier for the business to which the addon belongs.
      sig { returns(String) }
      attr_accessor :business_id

      # Created time
      sig { returns(Time) }
      attr_accessor :created_at

      # Currency of the Addon
      sig { returns(Dodopayments::Currency::TaggedSymbol) }
      attr_accessor :currency

      # The minimum quantity of the addon for each unit of the product. A value of 1 or
      # more makes the addon required.
      sig { returns(Integer) }
      attr_accessor :min_quantity

      # Name of the Addon
      sig { returns(String) }
      attr_accessor :name

      # The unit price of a flat addon. For the volume and graduated pricing models, the
      # first tier price.
      sig { returns(Integer) }
      attr_accessor :price

      # The pricing model of the addon.
      sig { returns(Dodopayments::AddonPricingModel::TaggedSymbol) }
      attr_accessor :pricing_model

      # Tax category applied to this Addon
      sig { returns(Dodopayments::TaxCategory::TaggedSymbol) }
      attr_accessor :tax_category

      # When the addon bills in a trial of its subscription.
      sig { returns(Dodopayments::AddonTrialBilling::TaggedSymbol) }
      attr_accessor :trial_billing

      # Updated time
      sig { returns(Time) }
      attr_accessor :updated_at

      # Optional description of the Addon
      sig { returns(T.nilable(String)) }
      attr_accessor :description

      # Image of the Addon
      sig { returns(T.nilable(String)) }
      attr_accessor :image

      # The maximum quantity of the addon for each unit of the product. Null means no
      # limit.
      sig { returns(T.nilable(Integer)) }
      attr_accessor :max_quantity

      # The tiers of a volume or a graduated addon. Absent for a flat addon.
      sig { returns(T.nilable(T::Array[Dodopayments::AddonPriceTier])) }
      attr_accessor :price_tiers

      sig do
        params(
          id: String,
          business_id: String,
          created_at: Time,
          currency: Dodopayments::Currency::OrSymbol,
          min_quantity: Integer,
          name: String,
          price: Integer,
          pricing_model: Dodopayments::AddonPricingModel::OrSymbol,
          tax_category: Dodopayments::TaxCategory::OrSymbol,
          trial_billing: Dodopayments::AddonTrialBilling::OrSymbol,
          updated_at: Time,
          description: T.nilable(String),
          image: T.nilable(String),
          max_quantity: T.nilable(Integer),
          price_tiers: T.nilable(T::Array[Dodopayments::AddonPriceTier::OrHash])
        ).returns(T.attached_class)
      end
      def self.new(
        # id of the Addon
        id:,
        # Unique identifier for the business to which the addon belongs.
        business_id:,
        # Created time
        created_at:,
        # Currency of the Addon
        currency:,
        # The minimum quantity of the addon for each unit of the product. A value of 1 or
        # more makes the addon required.
        min_quantity:,
        # Name of the Addon
        name:,
        # The unit price of a flat addon. For the volume and graduated pricing models, the
        # first tier price.
        price:,
        # The pricing model of the addon.
        pricing_model:,
        # Tax category applied to this Addon
        tax_category:,
        # When the addon bills in a trial of its subscription.
        trial_billing:,
        # Updated time
        updated_at:,
        # Optional description of the Addon
        description: nil,
        # Image of the Addon
        image: nil,
        # The maximum quantity of the addon for each unit of the product. Null means no
        # limit.
        max_quantity: nil,
        # The tiers of a volume or a graduated addon. Absent for a flat addon.
        price_tiers: nil
      )
      end

      sig do
        override.returns(
          {
            id: String,
            business_id: String,
            created_at: Time,
            currency: Dodopayments::Currency::TaggedSymbol,
            min_quantity: Integer,
            name: String,
            price: Integer,
            pricing_model: Dodopayments::AddonPricingModel::TaggedSymbol,
            tax_category: Dodopayments::TaxCategory::TaggedSymbol,
            trial_billing: Dodopayments::AddonTrialBilling::TaggedSymbol,
            updated_at: Time,
            description: T.nilable(String),
            image: T.nilable(String),
            max_quantity: T.nilable(Integer),
            price_tiers: T.nilable(T::Array[Dodopayments::AddonPriceTier])
          }
        )
      end
      def to_hash
      end
    end
  end
end

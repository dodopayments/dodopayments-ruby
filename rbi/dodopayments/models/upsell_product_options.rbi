# typed: strong

module Dodopayments
  module Models
    class UpsellProductOptions < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::UpsellProductOptions,
            Dodopayments::Internal::AnyHash
          )
        end

      # Each active collection that is a live trigger, or that has a product with a live
      # trigger. A collection has one row for each funnel.
      sig { returns(T::Array[Dodopayments::UpsellLiveCollection]) }
      attr_accessor :live_collections

      # Each product that a live funnel holds.
      sig { returns(T::Array[Dodopayments::UpsellLiveProduct]) }
      attr_accessor :live_products

      # The products that can be an upgrade of `upgrade_from`. Empty without
      # `upgrade_from`.
      sig { returns(T::Array[Dodopayments::UpsellUpgradeProduct]) }
      attr_accessor :upgrade_products

      # The facts that a product picker shows. Publish makes the decision.
      sig do
        params(
          live_collections:
            T::Array[Dodopayments::UpsellLiveCollection::OrHash],
          live_products: T::Array[Dodopayments::UpsellLiveProduct::OrHash],
          upgrade_products: T::Array[Dodopayments::UpsellUpgradeProduct::OrHash]
        ).returns(T.attached_class)
      end
      def self.new(
        # Each active collection that is a live trigger, or that has a product with a live
        # trigger. A collection has one row for each funnel.
        live_collections:,
        # Each product that a live funnel holds.
        live_products:,
        # The products that can be an upgrade of `upgrade_from`. Empty without
        # `upgrade_from`.
        upgrade_products:
      )
      end

      sig do
        override.returns(
          {
            live_collections: T::Array[Dodopayments::UpsellLiveCollection],
            live_products: T::Array[Dodopayments::UpsellLiveProduct],
            upgrade_products: T::Array[Dodopayments::UpsellUpgradeProduct]
          }
        )
      end
      def to_hash
      end
    end
  end
end

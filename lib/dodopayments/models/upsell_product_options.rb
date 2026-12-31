# frozen_string_literal: true

module Dodopayments
  module Models
    # @see Dodopayments::Resources::UpsellFunnels#retrieve_product_options
    class UpsellProductOptions < Dodopayments::Internal::Type::BaseModel
      # @!attribute live_collections
      #   Each active collection that is a live trigger, or that has a product with a live
      #   trigger. A collection has one row for each funnel.
      #
      #   @return [Array<Dodopayments::Models::UpsellLiveCollection>]
      required :live_collections,
               -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::UpsellLiveCollection] }

      # @!attribute live_products
      #   Each product that a live funnel holds.
      #
      #   @return [Array<Dodopayments::Models::UpsellLiveProduct>]
      required :live_products, -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::UpsellLiveProduct] }

      # @!attribute upgrade_products
      #   The products that can be an upgrade of `upgrade_from`. Empty without
      #   `upgrade_from`.
      #
      #   @return [Array<Dodopayments::Models::UpsellUpgradeProduct>]
      required :upgrade_products,
               -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::UpsellUpgradeProduct] }

      # @!method initialize(live_collections:, live_products:, upgrade_products:)
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::UpsellProductOptions} for more details.
      #
      #   The facts that a product picker shows. Publish makes the decision.
      #
      #   @param live_collections [Array<Dodopayments::Models::UpsellLiveCollection>] Each active collection that is a live trigger, or that has a product with a live
      #
      #   @param live_products [Array<Dodopayments::Models::UpsellLiveProduct>] Each product that a live funnel holds.
      #
      #   @param upgrade_products [Array<Dodopayments::Models::UpsellUpgradeProduct>] The products that can be an upgrade of `upgrade_from`. Empty without `upgrade_fr
    end
  end
end

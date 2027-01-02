# frozen_string_literal: true

module Dodopayments
  module Models
    # @see Dodopayments::Resources::Subscriptions#preview_change_plan
    class SubscriptionPreviewChangePlanParams < Dodopayments::Models::UpdateSubscriptionPlanReq
      extend Dodopayments::Internal::Type::RequestParameters::Converter
      include Dodopayments::Internal::Type::RequestParameters

      # @!attribute subscription_id
      #
      #   @return [String]
      required :subscription_id, String

      # @!method initialize(product_id:, proration_billing_mode:, quantity:, subscription_id:, adaptive_currency_fees_inclusive: nil, addons: nil, cancel_older_payment_link: nil, cancel_scheduled_change_plan: nil, collect_via_payment_link: nil, credit: nil, discount_code: nil, discount_codes: nil, effective_at: nil, invoice: nil, metadata: nil, on_payment_failure: nil, return_url: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::SubscriptionPreviewChangePlanParams} for more details.
      #
      #   @param product_id [String] Unique identifier of the product to subscribe to
      #
      #   @param proration_billing_mode [Symbol, Dodopayments::Models::UpdateSubscriptionPlanReq::ProrationBillingMode] Proration Billing Mode
      #
      #   @param quantity [Integer] Number of units to subscribe for. Must be at least 1.
      #
      #   @param subscription_id [String]
      #
      #   @param adaptive_currency_fees_inclusive [Boolean, nil] Whether adaptive currency fees should be included in the price (true) or added o
      #
      #   @param addons [Array<Dodopayments::Models::AttachAddon>, nil] Addons for the new plan.
      #
      #   @param cancel_older_payment_link [Boolean] Cancel the payment link of a pending plan change, so that this change
      #
      #   @param cancel_scheduled_change_plan [Boolean] Replace a scheduled plan change with this one.
      #
      #   @param collect_via_payment_link [Boolean] Collect the plan-change amount with a payment link. The customer then
      #
      #   @param credit [Symbol, Dodopayments::Models::UpdateSubscriptionPlanReq::Credit, nil] Where a downgrade credit goes. Only invoice-led subscriptions read it.
      #
      #   @param discount_code [String, nil] DEPRECATED: Use discount_codes instead. Cannot be used together with discount_co
      #
      #   @param discount_codes [Array<String>, nil] Stacked discount codes to apply to the new plan. Max 20.
      #
      #   @param effective_at [Symbol, Dodopayments::Models::UpdateSubscriptionPlanReq::EffectiveAt] When to apply the plan change.
      #
      #   @param invoice [Dodopayments::Models::UpdateSubscriptionPlanReq::Invoice, nil] The invoice of a plan change billed now. Only invoice-led subscriptions read it.
      #
      #   @param metadata [Hash{Symbol=>String, Float, Boolean}, nil] Metadata for the payment. If not passed, the metadata of the subscription will b
      #
      #   @param on_payment_failure [Symbol, Dodopayments::Models::UpdateSubscriptionPlanReq::OnPaymentFailure, nil] Controls behavior when the plan change payment fails.
      #
      #   @param return_url [String, nil] The URL that receives the customer after they pay the payment link.
      #
      #   @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end

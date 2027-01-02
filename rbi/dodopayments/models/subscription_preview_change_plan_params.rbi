# typed: strong

module Dodopayments
  module Models
    class SubscriptionPreviewChangePlanParams < Dodopayments::Models::UpdateSubscriptionPlanReq
      extend Dodopayments::Internal::Type::RequestParameters::Converter
      include Dodopayments::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::SubscriptionPreviewChangePlanParams,
            Dodopayments::Internal::AnyHash
          )
        end

      sig { returns(String) }
      attr_accessor :subscription_id

      sig do
        params(
          product_id: String,
          proration_billing_mode:
            Dodopayments::UpdateSubscriptionPlanReq::ProrationBillingMode::OrSymbol,
          quantity: Integer,
          subscription_id: String,
          adaptive_currency_fees_inclusive: T.nilable(T::Boolean),
          addons: T.nilable(T::Array[Dodopayments::AttachAddon::OrHash]),
          cancel_older_payment_link: T::Boolean,
          cancel_scheduled_change_plan: T::Boolean,
          collect_via_payment_link: T::Boolean,
          credit:
            T.nilable(
              Dodopayments::UpdateSubscriptionPlanReq::Credit::OrSymbol
            ),
          discount_code: T.nilable(String),
          discount_codes: T.nilable(T::Array[String]),
          effective_at:
            Dodopayments::UpdateSubscriptionPlanReq::EffectiveAt::OrSymbol,
          invoice:
            T.nilable(Dodopayments::UpdateSubscriptionPlanReq::Invoice::OrHash),
          metadata:
            T.nilable(T::Hash[Symbol, Dodopayments::MetadataItem::Variants]),
          on_payment_failure:
            T.nilable(
              Dodopayments::UpdateSubscriptionPlanReq::OnPaymentFailure::OrSymbol
            ),
          return_url: T.nilable(String),
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # Unique identifier of the product to subscribe to
        product_id:,
        # Proration Billing Mode
        proration_billing_mode:,
        # Number of units to subscribe for. Must be at least 1.
        quantity:,
        subscription_id:,
        # Whether adaptive currency fees should be included in the price (true) or added
        # on top (false). If not specified, uses the subscription's stored setting.
        adaptive_currency_fees_inclusive: nil,
        # Addons for the new plan. Note : Leaving this empty would remove any existing
        # addons
        addons: nil,
        # Cancel the payment link of a pending plan change, so that this change can
        # replace it.
        #
        # The link is cancelled only if the customer has not started to pay. A paid or
        # in-progress payment gives a `409`. A failed cancel gives a `503`, and a retry is
        # safe.
        #
        # The request is validated before the cancel. A later failure, for example an
        # amount below the minimum, leaves the subscription on its current plan with no
        # open link. A retry is safe.
        #
        # The preview route shares this request body and ignores this field.
        cancel_older_payment_link: nil,
        # Replace a scheduled plan change with this one.
        #
        # The scheduled change is cancelled by the transaction that applies this change. A
        # change that never applies leaves the schedule in place.
        #
        # `effective_at: next_billing_date` is allowed. The new schedule then replaces the
        # old one in the request transaction.
        #
        # A pending plan change still gets a `409`. This field does not affect it.
        #
        # The preview route shares this request body, so a preview that sets this field
        # also passes the scheduled-change `409`.
        cancel_scheduled_change_plan: nil,
        # Collect the plan-change amount with a payment link. The customer then pays on a
        # checkout page.
        #
        # The business needs the `allow_plan_change_via_payment_link` capability. The
        # request needs `effective_at: immediately`. The request also needs
        # `on_payment_failure: prevent_change`.
        #
        # The preview route shares this request body and ignores this field.
        collect_via_payment_link: nil,
        # Where a downgrade credit goes. Only invoice-led subscriptions read it. The
        # default is `customer_balance`.
        credit: nil,
        # DEPRECATED: Use discount_codes instead. Cannot be used together with
        # discount_codes.
        discount_code: nil,
        # Stacked discount codes to apply to the new plan. Max 20. Cannot be used together
        # with discount_code. If provided, replaces any existing discount codes. Empty
        # array removes all discounts. If not provided (None), existing discounts with
        # preserve_on_plan_change=true are preserved.
        discount_codes: nil,
        # When to apply the plan change.
        #
        # - `immediately` (default): Apply the plan change right away
        # - `next_billing_date`: Schedule the change for the next billing date
        effective_at: nil,
        # The invoice of a plan change billed now. Only invoice-led subscriptions read it.
        invoice: nil,
        # Metadata for the payment. If not passed, the metadata of the subscription will
        # be taken
        metadata: nil,
        # Controls behavior when the plan change payment fails.
        #
        # - `prevent_change`: Keep subscription on current plan until payment succeeds
        # - `apply_change` (default): Apply plan change immediately regardless of payment
        #   outcome
        #
        # With `effective_at: next_billing_date`, the plan change payment replaces the
        # renewal payment. If that payment fails with `prevent_change`, the plan change is
        # cancelled. The subscription then renews on the current plan, with the usual
        # payment retries.
        #
        # If not specified, uses the business-level default setting.
        on_payment_failure: nil,
        # The URL that receives the customer after they pay the payment link. Needs
        # `collect_via_payment_link: true`. Without it, the request gets a `422`. A change
        # that collects no money issues no link and does not use the URL. The preview
        # route validates this field but does not use it.
        #
        # The redirect adds `subscription_id`, `payment_id` and `status`. The `status`
        # value is the status of the plan-change payment. It is not the status of the
        # subscription. When that payment fails, the subscription stays active on its
        # current plan. To try again, call this endpoint again to get a new link. The new
        # plan can apply after the redirect, when the payment webhook arrives.
        return_url: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            product_id: String,
            proration_billing_mode:
              Dodopayments::UpdateSubscriptionPlanReq::ProrationBillingMode::OrSymbol,
            quantity: Integer,
            adaptive_currency_fees_inclusive: T.nilable(T::Boolean),
            addons: T.nilable(T::Array[Dodopayments::AttachAddon]),
            cancel_older_payment_link: T::Boolean,
            cancel_scheduled_change_plan: T::Boolean,
            collect_via_payment_link: T::Boolean,
            credit:
              T.nilable(
                Dodopayments::UpdateSubscriptionPlanReq::Credit::OrSymbol
              ),
            discount_code: T.nilable(String),
            discount_codes: T.nilable(T::Array[String]),
            effective_at:
              Dodopayments::UpdateSubscriptionPlanReq::EffectiveAt::OrSymbol,
            invoice:
              T.nilable(Dodopayments::UpdateSubscriptionPlanReq::Invoice),
            metadata:
              T.nilable(T::Hash[Symbol, Dodopayments::MetadataItem::Variants]),
            on_payment_failure:
              T.nilable(
                Dodopayments::UpdateSubscriptionPlanReq::OnPaymentFailure::OrSymbol
              ),
            return_url: T.nilable(String),
            subscription_id: String,
            request_options: Dodopayments::RequestOptions
          }
        )
      end
      def to_hash
      end
    end
  end
end

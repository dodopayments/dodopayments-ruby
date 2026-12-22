# typed: strong

module Dodopayments
  module Models
    # Event types for Dodo events
    module WebhookEventType
      extend Dodopayments::Internal::Type::Enum

      TaggedSymbol =
        T.type_alias { T.all(Symbol, Dodopayments::WebhookEventType) }
      OrSymbol = T.type_alias { T.any(Symbol, String) }

      PAYMENT_SUCCEEDED =
        T.let(
          :"payment.succeeded",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      PAYMENT_FAILED =
        T.let(:"payment.failed", Dodopayments::WebhookEventType::TaggedSymbol)
      PAYMENT_PROCESSING =
        T.let(
          :"payment.processing",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      PAYMENT_CANCELLED =
        T.let(
          :"payment.cancelled",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      REFUND_SUCCEEDED =
        T.let(:"refund.succeeded", Dodopayments::WebhookEventType::TaggedSymbol)
      REFUND_FAILED =
        T.let(:"refund.failed", Dodopayments::WebhookEventType::TaggedSymbol)
      DISPUTE_OPENED =
        T.let(:"dispute.opened", Dodopayments::WebhookEventType::TaggedSymbol)
      DISPUTE_EXPIRED =
        T.let(:"dispute.expired", Dodopayments::WebhookEventType::TaggedSymbol)
      DISPUTE_ACCEPTED =
        T.let(:"dispute.accepted", Dodopayments::WebhookEventType::TaggedSymbol)
      DISPUTE_CANCELLED =
        T.let(
          :"dispute.cancelled",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      DISPUTE_CHALLENGED =
        T.let(
          :"dispute.challenged",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      DISPUTE_WON =
        T.let(:"dispute.won", Dodopayments::WebhookEventType::TaggedSymbol)
      DISPUTE_LOST =
        T.let(:"dispute.lost", Dodopayments::WebhookEventType::TaggedSymbol)
      SUBSCRIPTION_ACTIVE =
        T.let(
          :"subscription.active",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      SUBSCRIPTION_RENEWED =
        T.let(
          :"subscription.renewed",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      SUBSCRIPTION_ON_HOLD =
        T.let(
          :"subscription.on_hold",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      SUBSCRIPTION_PAST_DUE =
        T.let(
          :"subscription.past_due",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      SUBSCRIPTION_PAUSED =
        T.let(
          :"subscription.paused",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      SUBSCRIPTION_UNPAUSED =
        T.let(
          :"subscription.unpaused",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      SUBSCRIPTION_CANCELLED =
        T.let(
          :"subscription.cancelled",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      SUBSCRIPTION_FAILED =
        T.let(
          :"subscription.failed",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      SUBSCRIPTION_EXPIRED =
        T.let(
          :"subscription.expired",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      SUBSCRIPTION_PLAN_CHANGED =
        T.let(
          :"subscription.plan_changed",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      SUBSCRIPTION_UPDATED =
        T.let(
          :"subscription.updated",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      SUBSCRIPTION_UPDATE_PAYMENT_METHOD =
        T.let(
          :"subscription.update_payment_method",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      SUBSCRIPTION_PAYMENT_METHOD_INACTIVE =
        T.let(
          :"subscription.payment_method_inactive",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      SUBSCRIPTION_UPCOMING_RESUME =
        T.let(
          :"subscription.upcoming_resume",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      INVOICE_FINALIZED =
        T.let(
          :"invoice.finalized",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      INVOICE_SENT =
        T.let(:"invoice.sent", Dodopayments::WebhookEventType::TaggedSymbol)
      INVOICE_PAID =
        T.let(:"invoice.paid", Dodopayments::WebhookEventType::TaggedSymbol)
      INVOICE_PAYMENT_FAILED =
        T.let(
          :"invoice.payment_failed",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      INVOICE_PAST_DUE =
        T.let(:"invoice.past_due", Dodopayments::WebhookEventType::TaggedSymbol)
      INVOICE_REOPENED =
        T.let(:"invoice.reopened", Dodopayments::WebhookEventType::TaggedSymbol)
      INVOICE_VOIDED =
        T.let(:"invoice.voided", Dodopayments::WebhookEventType::TaggedSymbol)
      INVOICE_MARKED_UNCOLLECTABLE =
        T.let(
          :"invoice.marked_uncollectable",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      LICENSE_KEY_CREATED =
        T.let(
          :"license_key.created",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      PAYOUT_CREATED =
        T.let(:"payout.created", Dodopayments::WebhookEventType::TaggedSymbol)
      PAYOUT_ON_HOLD =
        T.let(:"payout.on_hold", Dodopayments::WebhookEventType::TaggedSymbol)
      PAYOUT_IN_PROGRESS =
        T.let(
          :"payout.in_progress",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      PAYOUT_FAILED =
        T.let(:"payout.failed", Dodopayments::WebhookEventType::TaggedSymbol)
      PAYOUT_SUCCESS =
        T.let(:"payout.success", Dodopayments::WebhookEventType::TaggedSymbol)
      CREDIT_ADDED =
        T.let(:"credit.added", Dodopayments::WebhookEventType::TaggedSymbol)
      CREDIT_DEDUCTED =
        T.let(:"credit.deducted", Dodopayments::WebhookEventType::TaggedSymbol)
      CREDIT_EXPIRED =
        T.let(:"credit.expired", Dodopayments::WebhookEventType::TaggedSymbol)
      CREDIT_ROLLED_OVER =
        T.let(
          :"credit.rolled_over",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      CREDIT_ROLLOVER_FORFEITED =
        T.let(
          :"credit.rollover_forfeited",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      CREDIT_OVERAGE_CHARGED =
        T.let(
          :"credit.overage_charged",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      CREDIT_OVERAGE_RESET =
        T.let(
          :"credit.overage_reset",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      CREDIT_MANUAL_ADJUSTMENT =
        T.let(
          :"credit.manual_adjustment",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      CREDIT_BALANCE_LOW =
        T.let(
          :"credit.balance_low",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      CREDIT_AUTO_TOP_UP_SUCCEEDED =
        T.let(
          :"credit.auto_top_up.succeeded",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      CREDIT_AUTO_TOP_UP_FAILED =
        T.let(
          :"credit.auto_top_up.failed",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      ABANDONED_CHECKOUT_DETECTED =
        T.let(
          :"abandoned_checkout.detected",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      ABANDONED_CHECKOUT_RECOVERED =
        T.let(
          :"abandoned_checkout.recovered",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      CHECKOUT_SESSION_BLOCKED =
        T.let(
          :"checkout_session.blocked",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      CHECKOUT_SESSION_CREATED =
        T.let(
          :"checkout_session.created",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      CHECKOUT_SESSION_UPDATED =
        T.let(
          :"checkout_session.updated",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      CHECKOUT_SESSION_EXPIRED =
        T.let(
          :"checkout_session.expired",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      CUSTOMER_CREATED =
        T.let(:"customer.created", Dodopayments::WebhookEventType::TaggedSymbol)
      CUSTOMER_UPDATED =
        T.let(:"customer.updated", Dodopayments::WebhookEventType::TaggedSymbol)
      PRODUCT_CREATED =
        T.let(:"product.created", Dodopayments::WebhookEventType::TaggedSymbol)
      PRODUCT_UPDATED =
        T.let(:"product.updated", Dodopayments::WebhookEventType::TaggedSymbol)
      DISCOUNT_CREATED =
        T.let(:"discount.created", Dodopayments::WebhookEventType::TaggedSymbol)
      DISCOUNT_UPDATED =
        T.let(:"discount.updated", Dodopayments::WebhookEventType::TaggedSymbol)
      DISCOUNT_DELETED =
        T.let(:"discount.deleted", Dodopayments::WebhookEventType::TaggedSymbol)
      SUBSCRIPTION_REACTIVATED =
        T.let(
          :"subscription.reactivated",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      DUNNING_STARTED =
        T.let(:"dunning.started", Dodopayments::WebhookEventType::TaggedSymbol)
      DUNNING_RECOVERED =
        T.let(
          :"dunning.recovered",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      ENTITLEMENT_GRANT_CREATED =
        T.let(
          :"entitlement_grant.created",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      ENTITLEMENT_GRANT_DELIVERED =
        T.let(
          :"entitlement_grant.delivered",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      ENTITLEMENT_GRANT_FAILED =
        T.let(
          :"entitlement_grant.failed",
          Dodopayments::WebhookEventType::TaggedSymbol
        )
      ENTITLEMENT_GRANT_REVOKED =
        T.let(
          :"entitlement_grant.revoked",
          Dodopayments::WebhookEventType::TaggedSymbol
        )

      sig do
        override.returns(T::Array[Dodopayments::WebhookEventType::TaggedSymbol])
      end
      def self.values
      end
    end
  end
end

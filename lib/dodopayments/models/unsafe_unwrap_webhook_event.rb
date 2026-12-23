# frozen_string_literal: true

module Dodopayments
  module Models
    module UnsafeUnwrapWebhookEvent
      extend Dodopayments::Internal::Type::Union

      discriminator :type

      variant :"abandoned_checkout.detected", -> { Dodopayments::AbandonedCheckoutDetectedWebhookEvent }

      variant :"abandoned_checkout.recovered", -> { Dodopayments::AbandonedCheckoutRecoveredWebhookEvent }

      variant :"checkout_session.blocked", -> { Dodopayments::CheckoutSessionBlockedWebhookEvent }

      variant :"checkout_session.created", -> { Dodopayments::CheckoutSessionCreatedWebhookEvent }

      variant :"checkout_session.expired", -> { Dodopayments::CheckoutSessionExpiredWebhookEvent }

      variant :"checkout_session.updated", -> { Dodopayments::CheckoutSessionUpdatedWebhookEvent }

      variant :"credit.added", -> { Dodopayments::CreditAddedWebhookEvent }

      variant :"credit.auto_top_up.failed", -> { Dodopayments::CreditAutoTopUpFailedWebhookEvent }

      variant :"credit.auto_top_up.succeeded", -> { Dodopayments::CreditAutoTopUpSucceededWebhookEvent }

      variant :"credit.balance_low", -> { Dodopayments::CreditBalanceLowWebhookEvent }

      variant :"credit.deducted", -> { Dodopayments::CreditDeductedWebhookEvent }

      variant :"credit.expired", -> { Dodopayments::CreditExpiredWebhookEvent }

      variant :"credit.manual_adjustment", -> { Dodopayments::CreditManualAdjustmentWebhookEvent }

      variant :"credit.overage_charged", -> { Dodopayments::CreditOverageChargedWebhookEvent }

      variant :"credit.overage_reset", -> { Dodopayments::CreditOverageResetWebhookEvent }

      variant :"credit.rolled_over", -> { Dodopayments::CreditRolledOverWebhookEvent }

      variant :"credit.rollover_forfeited", -> { Dodopayments::CreditRolloverForfeitedWebhookEvent }

      variant :"customer.created", -> { Dodopayments::CustomerCreatedWebhookEvent }

      variant :"customer.updated", -> { Dodopayments::CustomerUpdatedWebhookEvent }

      variant :"discount.created", -> { Dodopayments::DiscountCreatedWebhookEvent }

      variant :"discount.deleted", -> { Dodopayments::DiscountDeletedWebhookEvent }

      variant :"discount.updated", -> { Dodopayments::DiscountUpdatedWebhookEvent }

      variant :"dispute.accepted", -> { Dodopayments::DisputeAcceptedWebhookEvent }

      variant :"dispute.cancelled", -> { Dodopayments::DisputeCancelledWebhookEvent }

      variant :"dispute.challenged", -> { Dodopayments::DisputeChallengedWebhookEvent }

      variant :"dispute.expired", -> { Dodopayments::DisputeExpiredWebhookEvent }

      variant :"dispute.lost", -> { Dodopayments::DisputeLostWebhookEvent }

      variant :"dispute.opened", -> { Dodopayments::DisputeOpenedWebhookEvent }

      variant :"dispute.won", -> { Dodopayments::DisputeWonWebhookEvent }

      variant :"dunning.recovered", -> { Dodopayments::DunningRecoveredWebhookEvent }

      variant :"dunning.started", -> { Dodopayments::DunningStartedWebhookEvent }

      variant :"entitlement_grant.created", -> { Dodopayments::EntitlementGrantCreatedWebhookEvent }

      variant :"entitlement_grant.delivered", -> { Dodopayments::EntitlementGrantDeliveredWebhookEvent }

      variant :"entitlement_grant.failed", -> { Dodopayments::EntitlementGrantFailedWebhookEvent }

      variant :"entitlement_grant.revoked", -> { Dodopayments::EntitlementGrantRevokedWebhookEvent }

      variant :"invoice.finalized", -> { Dodopayments::InvoiceFinalizedWebhookEvent }

      variant :"invoice.marked_uncollectable", -> { Dodopayments::InvoiceMarkedUncollectableWebhookEvent }

      variant :"invoice.paid", -> { Dodopayments::InvoicePaidWebhookEvent }

      variant :"invoice.past_due", -> { Dodopayments::InvoicePastDueWebhookEvent }

      variant :"invoice.payment_failed", -> { Dodopayments::InvoicePaymentFailedWebhookEvent }

      variant :"invoice.reopened", -> { Dodopayments::InvoiceReopenedWebhookEvent }

      variant :"invoice.sent", -> { Dodopayments::InvoiceSentWebhookEvent }

      variant :"invoice.voided", -> { Dodopayments::InvoiceVoidedWebhookEvent }

      variant :"license_key.created", -> { Dodopayments::LicenseKeyCreatedWebhookEvent }

      variant :"payment.cancelled", -> { Dodopayments::PaymentCancelledWebhookEvent }

      variant :"payment.failed", -> { Dodopayments::PaymentFailedWebhookEvent }

      variant :"payment.processing", -> { Dodopayments::PaymentProcessingWebhookEvent }

      variant :"payment.succeeded", -> { Dodopayments::PaymentSucceededWebhookEvent }

      variant :"payout.created", -> { Dodopayments::PayoutCreatedWebhookEvent }

      variant :"payout.failed", -> { Dodopayments::PayoutFailedWebhookEvent }

      variant :"payout.in_progress", -> { Dodopayments::PayoutInProgressWebhookEvent }

      variant :"payout.on_hold", -> { Dodopayments::PayoutOnHoldWebhookEvent }

      variant :"payout.success", -> { Dodopayments::PayoutSuccessWebhookEvent }

      variant :"product.created", -> { Dodopayments::ProductCreatedWebhookEvent }

      variant :"product.updated", -> { Dodopayments::ProductUpdatedWebhookEvent }

      variant :"refund.failed", -> { Dodopayments::RefundFailedWebhookEvent }

      variant :"refund.succeeded", -> { Dodopayments::RefundSucceededWebhookEvent }

      variant :"subscription.active", -> { Dodopayments::SubscriptionActiveWebhookEvent }

      variant :"subscription.cancelled", -> { Dodopayments::SubscriptionCancelledWebhookEvent }

      variant :"subscription.expired", -> { Dodopayments::SubscriptionExpiredWebhookEvent }

      variant :"subscription.failed", -> { Dodopayments::SubscriptionFailedWebhookEvent }

      variant :"subscription.on_hold", -> { Dodopayments::SubscriptionOnHoldWebhookEvent }

      variant :"subscription.past_due", -> { Dodopayments::SubscriptionPastDueWebhookEvent }

      variant :"subscription.paused", -> { Dodopayments::SubscriptionPausedWebhookEvent }

      variant :"subscription.payment_method_inactive",
              -> { Dodopayments::SubscriptionPaymentMethodInactiveWebhookEvent }

      variant :"subscription.plan_changed", -> { Dodopayments::SubscriptionPlanChangedWebhookEvent }

      variant :"subscription.reactivated", -> { Dodopayments::SubscriptionReactivatedWebhookEvent }

      variant :"subscription.renewed", -> { Dodopayments::SubscriptionRenewedWebhookEvent }

      variant :"subscription.unpaused", -> { Dodopayments::SubscriptionUnpausedWebhookEvent }

      variant :"subscription.upcoming_resume", -> { Dodopayments::SubscriptionUpcomingResumeWebhookEvent }

      variant :"subscription.update_payment_method",
              -> { Dodopayments::SubscriptionUpdatePaymentMethodWebhookEvent }

      variant :"subscription.updated", -> { Dodopayments::SubscriptionUpdatedWebhookEvent }

      # @!method self.variants
      #   @return [Array(Dodopayments::Models::AbandonedCheckoutDetectedWebhookEvent, Dodopayments::Models::AbandonedCheckoutRecoveredWebhookEvent, Dodopayments::Models::CheckoutSessionBlockedWebhookEvent, Dodopayments::Models::CheckoutSessionCreatedWebhookEvent, Dodopayments::Models::CheckoutSessionExpiredWebhookEvent, Dodopayments::Models::CheckoutSessionUpdatedWebhookEvent, Dodopayments::Models::CreditAddedWebhookEvent, Dodopayments::Models::CreditAutoTopUpFailedWebhookEvent, Dodopayments::Models::CreditAutoTopUpSucceededWebhookEvent, Dodopayments::Models::CreditBalanceLowWebhookEvent, Dodopayments::Models::CreditDeductedWebhookEvent, Dodopayments::Models::CreditExpiredWebhookEvent, Dodopayments::Models::CreditManualAdjustmentWebhookEvent, Dodopayments::Models::CreditOverageChargedWebhookEvent, Dodopayments::Models::CreditOverageResetWebhookEvent, Dodopayments::Models::CreditRolledOverWebhookEvent, Dodopayments::Models::CreditRolloverForfeitedWebhookEvent, Dodopayments::Models::CustomerCreatedWebhookEvent, Dodopayments::Models::CustomerUpdatedWebhookEvent, Dodopayments::Models::DiscountCreatedWebhookEvent, Dodopayments::Models::DiscountDeletedWebhookEvent, Dodopayments::Models::DiscountUpdatedWebhookEvent, Dodopayments::Models::DisputeAcceptedWebhookEvent, Dodopayments::Models::DisputeCancelledWebhookEvent, Dodopayments::Models::DisputeChallengedWebhookEvent, Dodopayments::Models::DisputeExpiredWebhookEvent, Dodopayments::Models::DisputeLostWebhookEvent, Dodopayments::Models::DisputeOpenedWebhookEvent, Dodopayments::Models::DisputeWonWebhookEvent, Dodopayments::Models::DunningRecoveredWebhookEvent, Dodopayments::Models::DunningStartedWebhookEvent, Dodopayments::Models::EntitlementGrantCreatedWebhookEvent, Dodopayments::Models::EntitlementGrantDeliveredWebhookEvent, Dodopayments::Models::EntitlementGrantFailedWebhookEvent, Dodopayments::Models::EntitlementGrantRevokedWebhookEvent, Dodopayments::Models::InvoiceFinalizedWebhookEvent, Dodopayments::Models::InvoiceMarkedUncollectableWebhookEvent, Dodopayments::Models::InvoicePaidWebhookEvent, Dodopayments::Models::InvoicePastDueWebhookEvent, Dodopayments::Models::InvoicePaymentFailedWebhookEvent, Dodopayments::Models::InvoiceReopenedWebhookEvent, Dodopayments::Models::InvoiceSentWebhookEvent, Dodopayments::Models::InvoiceVoidedWebhookEvent, Dodopayments::Models::LicenseKeyCreatedWebhookEvent, Dodopayments::Models::PaymentCancelledWebhookEvent, Dodopayments::Models::PaymentFailedWebhookEvent, Dodopayments::Models::PaymentProcessingWebhookEvent, Dodopayments::Models::PaymentSucceededWebhookEvent, Dodopayments::Models::PayoutCreatedWebhookEvent, Dodopayments::Models::PayoutFailedWebhookEvent, Dodopayments::Models::PayoutInProgressWebhookEvent, Dodopayments::Models::PayoutOnHoldWebhookEvent, Dodopayments::Models::PayoutSuccessWebhookEvent, Dodopayments::Models::ProductCreatedWebhookEvent, Dodopayments::Models::ProductUpdatedWebhookEvent, Dodopayments::Models::RefundFailedWebhookEvent, Dodopayments::Models::RefundSucceededWebhookEvent, Dodopayments::Models::SubscriptionActiveWebhookEvent, Dodopayments::Models::SubscriptionCancelledWebhookEvent, Dodopayments::Models::SubscriptionExpiredWebhookEvent, Dodopayments::Models::SubscriptionFailedWebhookEvent, Dodopayments::Models::SubscriptionOnHoldWebhookEvent, Dodopayments::Models::SubscriptionPastDueWebhookEvent, Dodopayments::Models::SubscriptionPausedWebhookEvent, Dodopayments::Models::SubscriptionPaymentMethodInactiveWebhookEvent, Dodopayments::Models::SubscriptionPlanChangedWebhookEvent, Dodopayments::Models::SubscriptionReactivatedWebhookEvent, Dodopayments::Models::SubscriptionRenewedWebhookEvent, Dodopayments::Models::SubscriptionUnpausedWebhookEvent, Dodopayments::Models::SubscriptionUpcomingResumeWebhookEvent, Dodopayments::Models::SubscriptionUpdatePaymentMethodWebhookEvent, Dodopayments::Models::SubscriptionUpdatedWebhookEvent)]
    end
  end
end

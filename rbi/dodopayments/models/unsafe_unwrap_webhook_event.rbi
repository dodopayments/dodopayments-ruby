# typed: strong

module Dodopayments
  module Models
    module UnsafeUnwrapWebhookEvent
      extend Dodopayments::Internal::Type::Union

      Variants =
        T.type_alias do
          T.any(
            Dodopayments::AbandonedCheckoutDetectedWebhookEvent,
            Dodopayments::AbandonedCheckoutRecoveredWebhookEvent,
            Dodopayments::CheckoutSessionBlockedWebhookEvent,
            Dodopayments::CheckoutSessionCreatedWebhookEvent,
            Dodopayments::CheckoutSessionExpiredWebhookEvent,
            Dodopayments::CheckoutSessionUpdatedWebhookEvent,
            Dodopayments::CreditAddedWebhookEvent,
            Dodopayments::CreditAutoTopUpFailedWebhookEvent,
            Dodopayments::CreditAutoTopUpSucceededWebhookEvent,
            Dodopayments::CreditBalanceLowWebhookEvent,
            Dodopayments::CreditDeductedWebhookEvent,
            Dodopayments::CreditExpiredWebhookEvent,
            Dodopayments::CreditManualAdjustmentWebhookEvent,
            Dodopayments::CreditOverageChargedWebhookEvent,
            Dodopayments::CreditOverageResetWebhookEvent,
            Dodopayments::CreditRolledOverWebhookEvent,
            Dodopayments::CreditRolloverForfeitedWebhookEvent,
            Dodopayments::CustomerCreatedWebhookEvent,
            Dodopayments::CustomerUpdatedWebhookEvent,
            Dodopayments::DiscountCreatedWebhookEvent,
            Dodopayments::DiscountDeletedWebhookEvent,
            Dodopayments::DiscountUpdatedWebhookEvent,
            Dodopayments::DisputeAcceptedWebhookEvent,
            Dodopayments::DisputeCancelledWebhookEvent,
            Dodopayments::DisputeChallengedWebhookEvent,
            Dodopayments::DisputeExpiredWebhookEvent,
            Dodopayments::DisputeLostWebhookEvent,
            Dodopayments::DisputeOpenedWebhookEvent,
            Dodopayments::DisputeWonWebhookEvent,
            Dodopayments::DunningRecoveredWebhookEvent,
            Dodopayments::DunningStartedWebhookEvent,
            Dodopayments::EntitlementGrantCreatedWebhookEvent,
            Dodopayments::EntitlementGrantDeliveredWebhookEvent,
            Dodopayments::EntitlementGrantFailedWebhookEvent,
            Dodopayments::EntitlementGrantRevokedWebhookEvent,
            Dodopayments::InvoiceFinalizedWebhookEvent,
            Dodopayments::InvoiceMarkedUncollectableWebhookEvent,
            Dodopayments::InvoicePaidWebhookEvent,
            Dodopayments::InvoicePastDueWebhookEvent,
            Dodopayments::InvoicePaymentFailedWebhookEvent,
            Dodopayments::InvoiceReopenedWebhookEvent,
            Dodopayments::InvoiceSentWebhookEvent,
            Dodopayments::InvoiceVoidedWebhookEvent,
            Dodopayments::LicenseKeyCreatedWebhookEvent,
            Dodopayments::PaymentCancelledWebhookEvent,
            Dodopayments::PaymentFailedWebhookEvent,
            Dodopayments::PaymentProcessingWebhookEvent,
            Dodopayments::PaymentSucceededWebhookEvent,
            Dodopayments::PayoutCreatedWebhookEvent,
            Dodopayments::PayoutFailedWebhookEvent,
            Dodopayments::PayoutInProgressWebhookEvent,
            Dodopayments::PayoutOnHoldWebhookEvent,
            Dodopayments::PayoutSuccessWebhookEvent,
            Dodopayments::ProductCreatedWebhookEvent,
            Dodopayments::ProductUpdatedWebhookEvent,
            Dodopayments::RefundFailedWebhookEvent,
            Dodopayments::RefundSucceededWebhookEvent,
            Dodopayments::SubscriptionActiveWebhookEvent,
            Dodopayments::SubscriptionCancelledWebhookEvent,
            Dodopayments::SubscriptionExpiredWebhookEvent,
            Dodopayments::SubscriptionFailedWebhookEvent,
            Dodopayments::SubscriptionOnHoldWebhookEvent,
            Dodopayments::SubscriptionPastDueWebhookEvent,
            Dodopayments::SubscriptionPausedWebhookEvent,
            Dodopayments::SubscriptionPaymentMethodInactiveWebhookEvent,
            Dodopayments::SubscriptionPlanChangedWebhookEvent,
            Dodopayments::SubscriptionReactivatedWebhookEvent,
            Dodopayments::SubscriptionRenewedWebhookEvent,
            Dodopayments::SubscriptionUnpausedWebhookEvent,
            Dodopayments::SubscriptionUpcomingResumeWebhookEvent,
            Dodopayments::SubscriptionUpdatePaymentMethodWebhookEvent,
            Dodopayments::SubscriptionUpdatedWebhookEvent
          )
        end

      sig do
        override.returns(
          T::Array[Dodopayments::UnsafeUnwrapWebhookEvent::Variants]
        )
      end
      def self.variants
      end
    end
  end
end

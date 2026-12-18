# frozen_string_literal: true

module Dodopayments
  module Models
    # Event types for Dodo events
    module WebhookEventType
      extend Dodopayments::Internal::Type::Enum

      PAYMENT_SUCCEEDED = :"payment.succeeded"
      PAYMENT_FAILED = :"payment.failed"
      PAYMENT_PROCESSING = :"payment.processing"
      PAYMENT_CANCELLED = :"payment.cancelled"
      REFUND_SUCCEEDED = :"refund.succeeded"
      REFUND_FAILED = :"refund.failed"
      DISPUTE_OPENED = :"dispute.opened"
      DISPUTE_EXPIRED = :"dispute.expired"
      DISPUTE_ACCEPTED = :"dispute.accepted"
      DISPUTE_CANCELLED = :"dispute.cancelled"
      DISPUTE_CHALLENGED = :"dispute.challenged"
      DISPUTE_WON = :"dispute.won"
      DISPUTE_LOST = :"dispute.lost"
      SUBSCRIPTION_ACTIVE = :"subscription.active"
      SUBSCRIPTION_RENEWED = :"subscription.renewed"
      SUBSCRIPTION_ON_HOLD = :"subscription.on_hold"
      SUBSCRIPTION_PAST_DUE = :"subscription.past_due"
      SUBSCRIPTION_PAUSED = :"subscription.paused"
      SUBSCRIPTION_UNPAUSED = :"subscription.unpaused"
      SUBSCRIPTION_CANCELLED = :"subscription.cancelled"
      SUBSCRIPTION_FAILED = :"subscription.failed"
      SUBSCRIPTION_EXPIRED = :"subscription.expired"
      SUBSCRIPTION_PLAN_CHANGED = :"subscription.plan_changed"
      SUBSCRIPTION_UPDATED = :"subscription.updated"
      SUBSCRIPTION_UPDATE_PAYMENT_METHOD = :"subscription.update_payment_method"
      SUBSCRIPTION_PAYMENT_METHOD_INACTIVE = :"subscription.payment_method_inactive"
      INVOICE_FINALIZED = :"invoice.finalized"
      INVOICE_SENT = :"invoice.sent"
      INVOICE_PAID = :"invoice.paid"
      INVOICE_PAYMENT_FAILED = :"invoice.payment_failed"
      INVOICE_PAST_DUE = :"invoice.past_due"
      INVOICE_REOPENED = :"invoice.reopened"
      INVOICE_VOIDED = :"invoice.voided"
      INVOICE_MARKED_UNCOLLECTABLE = :"invoice.marked_uncollectable"
      LICENSE_KEY_CREATED = :"license_key.created"
      PAYOUT_CREATED = :"payout.created"
      PAYOUT_ON_HOLD = :"payout.on_hold"
      PAYOUT_IN_PROGRESS = :"payout.in_progress"
      PAYOUT_FAILED = :"payout.failed"
      PAYOUT_SUCCESS = :"payout.success"
      CREDIT_ADDED = :"credit.added"
      CREDIT_DEDUCTED = :"credit.deducted"
      CREDIT_EXPIRED = :"credit.expired"
      CREDIT_ROLLED_OVER = :"credit.rolled_over"
      CREDIT_ROLLOVER_FORFEITED = :"credit.rollover_forfeited"
      CREDIT_OVERAGE_CHARGED = :"credit.overage_charged"
      CREDIT_OVERAGE_RESET = :"credit.overage_reset"
      CREDIT_MANUAL_ADJUSTMENT = :"credit.manual_adjustment"
      CREDIT_BALANCE_LOW = :"credit.balance_low"
      CREDIT_AUTO_TOP_UP_SUCCEEDED = :"credit.auto_top_up.succeeded"
      CREDIT_AUTO_TOP_UP_FAILED = :"credit.auto_top_up.failed"
      ABANDONED_CHECKOUT_DETECTED = :"abandoned_checkout.detected"
      ABANDONED_CHECKOUT_RECOVERED = :"abandoned_checkout.recovered"
      CHECKOUT_SESSION_BLOCKED = :"checkout_session.blocked"
      DUNNING_STARTED = :"dunning.started"
      DUNNING_RECOVERED = :"dunning.recovered"
      ENTITLEMENT_GRANT_CREATED = :"entitlement_grant.created"
      ENTITLEMENT_GRANT_DELIVERED = :"entitlement_grant.delivered"
      ENTITLEMENT_GRANT_FAILED = :"entitlement_grant.failed"
      ENTITLEMENT_GRANT_REVOKED = :"entitlement_grant.revoked"

      # @!method self.values
      #   @return [Array<Symbol>]
    end
  end
end

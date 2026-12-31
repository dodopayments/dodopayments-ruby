# frozen_string_literal: true

require_relative "../test_helper"

class Dodopayments::Test::Resources::SubscriptionsTest < Dodopayments::Test::ResourceTest
  def test_create_required_params
    response =
      @dodo_payments.subscriptions.create(
        billing: {country: :AF},
        customer: {customer_id: "customer_id"},
        product_id: "product_id",
        quantity: 0
      )

    assert_pattern do
      response => Dodopayments::Models::SubscriptionCreateResponse
    end

    assert_pattern do
      response => {
        addons: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::AddonCartResponseItem]),
        customer: Dodopayments::CustomerLimitedDetails,
        metadata: ^(Dodopayments::Internal::Type::HashOf[union: Dodopayments::MetadataItem]),
        payment_id: String,
        payment_method_required: Dodopayments::Internal::Type::Boolean,
        recurring_pre_tax_amount: Integer,
        subscription_id: String,
        client_secret: String | nil,
        discount_id: String | nil,
        discount_ids: ^(Dodopayments::Internal::Type::ArrayOf[String]) | nil,
        expires_on: Time | nil,
        one_time_product_cart: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::Models::SubscriptionCreateResponse::OneTimeProductCart]) | nil,
        payment_link: String | nil,
        trial_amount: Integer | nil
      }
    end
  end

  def test_retrieve
    response = @dodo_payments.subscriptions.retrieve("sub_Iuaq622bbmmfOGrVTqdXv")

    assert_pattern do
      response => Dodopayments::Subscription
    end

    assert_pattern do
      response => {
        addons: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::AddonCartResponseItem]),
        billing: Dodopayments::BillingAddress,
        billing_mode: Dodopayments::Subscription::BillingMode,
        brand_id: String,
        cancel_at_next_billing_date: Dodopayments::Internal::Type::Boolean,
        created_at: Time,
        credit_entitlement_cart: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::CreditEntitlementCartResponse]),
        currency: Dodopayments::Currency,
        customer: Dodopayments::CustomerLimitedDetails,
        has_payment_method: Dodopayments::Internal::Type::Boolean,
        metadata: ^(Dodopayments::Internal::Type::HashOf[union: Dodopayments::MetadataItem]),
        meter_credit_entitlement_cart: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::MeterCreditEntitlementCartResponse]),
        meters: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::MeterCartResponseItem]),
        next_billing_date: Time,
        on_demand: Dodopayments::Internal::Type::Boolean,
        pause_at_next_billing_date: Dodopayments::Internal::Type::Boolean,
        payment_frequency_count: Integer,
        payment_frequency_interval: Dodopayments::TimeInterval,
        previous_billing_date: Time,
        product_id: String,
        quantity: Integer,
        recurring_pre_tax_amount: Integer,
        status: Dodopayments::SubscriptionStatus,
        subscription_id: String,
        subscription_period_count: Integer,
        subscription_period_interval: Dodopayments::TimeInterval,
        tax_inclusive: Dodopayments::Internal::Type::Boolean,
        trial_period_days: Integer,
        trial_type: Dodopayments::TrialType,
        cancellation_comment: String | nil,
        cancellation_feedback: Dodopayments::CancellationFeedback | nil,
        cancelled_at: Time | nil,
        cancelled_by: Dodopayments::SubscriptionCancelledBy | nil,
        collection_method: Dodopayments::CollectionMethod | nil,
        custom_field_responses: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::CustomFieldResponse]) | nil,
        customer_business_name: String | nil,
        discount_cycles_remaining: Integer | nil,
        discount_id: String | nil,
        discounts: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::DiscountDetail]) | nil,
        expires_at: Time | nil,
        paused_at: Time | nil,
        payment_method_id: String | nil,
        payment_terms_days: Integer | nil,
        resumes_at: Time | nil,
        scheduled_change: Dodopayments::ScheduledPlanChange | nil,
        tax_id: String | nil,
        trial_amount: Integer | nil,
        trial_end: Time | nil,
        trial_start: Time | nil,
        usage_threshold_amount: Integer | nil,
        usage_threshold_failure_action: Dodopayments::UsageThresholdFailureAction | nil
      }
    end
  end

  def test_update
    response = @dodo_payments.subscriptions.update("sub_Iuaq622bbmmfOGrVTqdXv")

    assert_pattern do
      response => Dodopayments::Subscription
    end

    assert_pattern do
      response => {
        addons: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::AddonCartResponseItem]),
        billing: Dodopayments::BillingAddress,
        billing_mode: Dodopayments::Subscription::BillingMode,
        brand_id: String,
        cancel_at_next_billing_date: Dodopayments::Internal::Type::Boolean,
        created_at: Time,
        credit_entitlement_cart: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::CreditEntitlementCartResponse]),
        currency: Dodopayments::Currency,
        customer: Dodopayments::CustomerLimitedDetails,
        has_payment_method: Dodopayments::Internal::Type::Boolean,
        metadata: ^(Dodopayments::Internal::Type::HashOf[union: Dodopayments::MetadataItem]),
        meter_credit_entitlement_cart: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::MeterCreditEntitlementCartResponse]),
        meters: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::MeterCartResponseItem]),
        next_billing_date: Time,
        on_demand: Dodopayments::Internal::Type::Boolean,
        pause_at_next_billing_date: Dodopayments::Internal::Type::Boolean,
        payment_frequency_count: Integer,
        payment_frequency_interval: Dodopayments::TimeInterval,
        previous_billing_date: Time,
        product_id: String,
        quantity: Integer,
        recurring_pre_tax_amount: Integer,
        status: Dodopayments::SubscriptionStatus,
        subscription_id: String,
        subscription_period_count: Integer,
        subscription_period_interval: Dodopayments::TimeInterval,
        tax_inclusive: Dodopayments::Internal::Type::Boolean,
        trial_period_days: Integer,
        trial_type: Dodopayments::TrialType,
        cancellation_comment: String | nil,
        cancellation_feedback: Dodopayments::CancellationFeedback | nil,
        cancelled_at: Time | nil,
        cancelled_by: Dodopayments::SubscriptionCancelledBy | nil,
        collection_method: Dodopayments::CollectionMethod | nil,
        custom_field_responses: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::CustomFieldResponse]) | nil,
        customer_business_name: String | nil,
        discount_cycles_remaining: Integer | nil,
        discount_id: String | nil,
        discounts: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::DiscountDetail]) | nil,
        expires_at: Time | nil,
        paused_at: Time | nil,
        payment_method_id: String | nil,
        payment_terms_days: Integer | nil,
        resumes_at: Time | nil,
        scheduled_change: Dodopayments::ScheduledPlanChange | nil,
        tax_id: String | nil,
        trial_amount: Integer | nil,
        trial_end: Time | nil,
        trial_start: Time | nil,
        usage_threshold_amount: Integer | nil,
        usage_threshold_failure_action: Dodopayments::UsageThresholdFailureAction | nil
      }
    end
  end

  def test_list
    response = @dodo_payments.subscriptions.list

    assert_pattern do
      response => Dodopayments::Internal::DefaultPageNumberPagination
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Dodopayments::Models::SubscriptionListResponse
    end

    assert_pattern do
      row => {
        billing: Dodopayments::BillingAddress,
        billing_mode: Dodopayments::Models::SubscriptionListResponse::BillingMode,
        cancel_at_next_billing_date: Dodopayments::Internal::Type::Boolean,
        created_at: Time,
        currency: Dodopayments::Currency,
        customer: Dodopayments::CustomerLimitedDetails,
        discounts: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::Models::SubscriptionListResponse::Discount]),
        has_payment_method: Dodopayments::Internal::Type::Boolean,
        metadata: ^(Dodopayments::Internal::Type::HashOf[union: Dodopayments::MetadataItem]),
        next_billing_date: Time,
        on_demand: Dodopayments::Internal::Type::Boolean,
        pause_at_next_billing_date: Dodopayments::Internal::Type::Boolean,
        payment_frequency_count: Integer,
        payment_frequency_interval: Dodopayments::TimeInterval,
        previous_billing_date: Time,
        product_id: String,
        quantity: Integer,
        recurring_pre_tax_amount: Integer,
        status: Dodopayments::SubscriptionStatus,
        subscription_id: String,
        subscription_period_count: Integer,
        subscription_period_interval: Dodopayments::TimeInterval,
        tax_inclusive: Dodopayments::Internal::Type::Boolean,
        trial_period_days: Integer,
        trial_type: Dodopayments::TrialType,
        cancelled_at: Time | nil,
        cancelled_by: Dodopayments::SubscriptionCancelledBy | nil,
        collection_method: Dodopayments::CollectionMethod | nil,
        customer_business_name: String | nil,
        discount_cycles_remaining: Integer | nil,
        discount_id: String | nil,
        paused_at: Time | nil,
        payment_method_id: String | nil,
        payment_terms_days: Integer | nil,
        product_name: String | nil,
        resumes_at: Time | nil,
        scheduled_change: Dodopayments::ScheduledPlanChange | nil,
        tax_id: String | nil,
        trial_amount: Integer | nil,
        trial_end: Time | nil,
        trial_start: Time | nil,
        usage_threshold_amount: Integer | nil,
        usage_threshold_failure_action: Dodopayments::UsageThresholdFailureAction | nil
      }
    end
  end

  def test_cancel_change_plan
    response = @dodo_payments.subscriptions.cancel_change_plan("sub_Iuaq622bbmmfOGrVTqdXv")

    assert_pattern do
      response => nil
    end
  end

  def test_change_plan_required_params
    response =
      @dodo_payments.subscriptions.change_plan(
        "sub_Iuaq622bbmmfOGrVTqdXv",
        product_id: "product_id",
        proration_billing_mode: :prorated_immediately,
        quantity: 0
      )

    assert_pattern do
      response => Dodopayments::Models::SubscriptionChangePlanResponse
    end

    assert_pattern do
      response => {
        client_secret: String | nil,
        expires_on: Time | nil,
        invoice_id: String | nil,
        payment_id: String | nil,
        payment_link: String | nil,
        refund_id: String | nil
      }
    end
  end

  def test_charge_required_params
    response = @dodo_payments.subscriptions.charge("sub_Iuaq622bbmmfOGrVTqdXv", product_price: 0)

    assert_pattern do
      response => Dodopayments::Models::SubscriptionChargeResponse
    end

    assert_pattern do
      response => {
        payment_id: String
      }
    end
  end

  def test_preview_change_plan_required_params
    response =
      @dodo_payments.subscriptions.preview_change_plan(
        "sub_Iuaq622bbmmfOGrVTqdXv",
        product_id: "product_id",
        proration_billing_mode: :prorated_immediately,
        quantity: 0
      )

    assert_pattern do
      response => Dodopayments::Models::SubscriptionPreviewChangePlanResponse
    end

    assert_pattern do
      response => {
        immediate_charge: Dodopayments::Models::SubscriptionPreviewChangePlanResponse::ImmediateCharge,
        new_plan: Dodopayments::Subscription,
        future_payments: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::FuturePayment]) | nil
      }
    end
  end

  def test_retrieve_credit_usage
    response = @dodo_payments.subscriptions.retrieve_credit_usage("sub_Iuaq622bbmmfOGrVTqdXv")

    assert_pattern do
      response => Dodopayments::Models::SubscriptionRetrieveCreditUsageResponse
    end

    assert_pattern do
      response => {
        items: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::Models::SubscriptionRetrieveCreditUsageResponse::Item]),
        subscription_id: String
      }
    end
  end

  def test_retrieve_upcoming_invoice
    response = @dodo_payments.subscriptions.retrieve_upcoming_invoice("subscription_id")

    assert_pattern do
      response => Dodopayments::Invoice
    end

    assert_pattern do
      response => {
        allowed_actions: ^(Dodopayments::Internal::Type::ArrayOf[enum: Dodopayments::Invoice::AllowedAction]),
        amount_due: Integer,
        amount_paid: Integer,
        amount_refunded: Integer,
        billing_mode: Dodopayments::Invoice::BillingMode,
        business_id: String,
        created_at: Time,
        credits: Integer,
        currency: Dodopayments::Currency,
        customer: Dodopayments::Invoice::Customer,
        discount_ids: ^(Dodopayments::Internal::Type::ArrayOf[String]),
        editable_fields: ^(Dodopayments::Internal::Type::ArrayOf[enum: Dodopayments::Invoice::EditableField]),
        frequency: Dodopayments::Invoice::Frequency,
        invoice_id: String,
        metadata: Dodopayments::Internal::Type::Unknown,
        refund_ids: ^(Dodopayments::Internal::Type::ArrayOf[String]),
        retry_count: Integer,
        review_required: Dodopayments::Internal::Type::Boolean,
        row_version: Integer,
        status: Dodopayments::InvoiceStatus,
        subscription_ids: ^(Dodopayments::Internal::Type::ArrayOf[String]),
        tags: ^(Dodopayments::Internal::Type::ArrayOf[enum: Dodopayments::Invoice::Tag]),
        tax: Integer,
        total_amount: Integer,
        collection_method: Dodopayments::CollectionMethod | nil,
        due_at: Time | nil,
        dunning_state: Dodopayments::DunningState | nil,
        finalized_at: Time | nil,
        hosted_url: String | nil,
        lines: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::InvoiceLine]) | nil,
        memo: String | nil,
        next_reminder_at: Time | nil,
        next_retry_at: Time | nil,
        payment_method_id: String | nil,
        payment_terms_days: Integer | nil,
        payments: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::Invoice::Payment]) | nil,
        pdf_url: String | nil,
        reminder_settings: Dodopayments::Invoice::ReminderSettings | nil,
        review_deadline: Time | nil,
        sent_at: Time | nil
      }
    end
  end

  def test_retrieve_usage_history
    response = @dodo_payments.subscriptions.retrieve_usage_history("sub_Iuaq622bbmmfOGrVTqdXv")

    assert_pattern do
      response => Dodopayments::Internal::DefaultPageNumberPagination
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Dodopayments::Models::SubscriptionRetrieveUsageHistoryResponse
    end

    assert_pattern do
      row => {
        end_date: Time,
        meters: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::Models::SubscriptionRetrieveUsageHistoryResponse::Meter]),
        start_date: Time
      }
    end
  end

  def test_start_trial_required_params
    response =
      @dodo_payments.subscriptions.start_trial(
        collection_method: :auto_charge,
        currency: :AED,
        customer_id: "customer_id",
        product_id: "product_id"
      )

    assert_pattern do
      response => Dodopayments::Models::SubscriptionStartTrialResponse
    end

    assert_pattern do
      response => {
        invoice_id: String,
        subscription_id: String,
        trial_ends_at: Time
      }
    end
  end

  def test_update_payment_method_required_params
    response =
      @dodo_payments.subscriptions.update_payment_method(
        "sub_Iuaq622bbmmfOGrVTqdXv",
        payment_method: {type: :new}
      )

    assert_pattern do
      response => Dodopayments::Models::SubscriptionUpdatePaymentMethodResponse
    end

    assert_pattern do
      response => {
        client_secret: String | nil,
        expires_on: Time | nil,
        payment_id: String | nil,
        payment_link: String | nil
      }
    end
  end
end

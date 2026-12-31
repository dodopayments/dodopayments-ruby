# frozen_string_literal: true

require_relative "../test_helper"

class Dodopayments::Test::Resources::PaymentsTest < Dodopayments::Test::ResourceTest
  def test_create_required_params
    response =
      @dodo_payments.payments.create(
        billing: {country: :AF},
        customer: {customer_id: "customer_id"},
        product_cart: [{product_id: "product_id", quantity: 0}]
      )

    assert_pattern do
      response => Dodopayments::Models::PaymentCreateResponse
    end

    assert_pattern do
      response => {
        client_secret: String,
        customer: Dodopayments::CustomerLimitedDetails,
        metadata: ^(Dodopayments::Internal::Type::HashOf[union: Dodopayments::MetadataItem]),
        payment_id: String,
        total_amount: Integer,
        discount_id: String | nil,
        discount_ids: ^(Dodopayments::Internal::Type::ArrayOf[String]) | nil,
        expires_on: Time | nil,
        payment_link: String | nil,
        product_cart: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::OneTimeProductCartItem]) | nil
      }
    end
  end

  def test_retrieve
    response = @dodo_payments.payments.retrieve("pay_gr4RizvMOXFJ6xca3y2tU")

    assert_pattern do
      response => Dodopayments::Payment
    end

    assert_pattern do
      response => {
        accepted_policies: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::AcceptedPolicy]),
        billing: Dodopayments::BillingAddress,
        brand_id: String,
        business_id: String,
        created_at: Time,
        currency: Dodopayments::Currency,
        customer: Dodopayments::CustomerLimitedDetails,
        digital_products_delivered: Dodopayments::Internal::Type::Boolean,
        disputes: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::Dispute]),
        includes_usage: Dodopayments::Internal::Type::Boolean,
        is_multi_subscription: Dodopayments::Internal::Type::Boolean,
        is_update_payment_method: Dodopayments::Internal::Type::Boolean,
        metadata: ^(Dodopayments::Internal::Type::HashOf[union: Dodopayments::MetadataItem]),
        payment_id: String,
        payment_provider: Dodopayments::Payment::PaymentProvider,
        refunds: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::RefundListItem]),
        retry_attempt: Integer,
        service_periods: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::SubscriptionServicePeriod]),
        settlement_amount: Integer,
        settlement_currency: Dodopayments::Currency,
        subscription_ids: ^(Dodopayments::Internal::Type::ArrayOf[String]),
        terms_accepted: Dodopayments::Internal::Type::Boolean,
        total_amount: Integer,
        card_exp_month: String | nil,
        card_exp_year: String | nil,
        card_holder_name: String | nil,
        card_issuing_country: Dodopayments::CountryCode | nil,
        card_last_four: String | nil,
        card_network: String | nil,
        card_type: String | nil,
        charge_type: Dodopayments::ChargeType | nil,
        checkout_session_id: String | nil,
        custom_field_responses: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::CustomFieldResponse]) | nil,
        discount_id: String | nil,
        discounts: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::DiscountDetail]) | nil,
        error_code: String | nil,
        error_message: String | nil,
        invoice_id: String | nil,
        invoice_url: String | nil,
        payment_link: String | nil,
        payment_method: String | nil,
        payment_method_id: String | nil,
        payment_method_type: String | nil,
        product_cart: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::Payment::ProductCart]) | nil,
        refund_status: Dodopayments::PaymentRefundStatus | nil,
        settlement_fee: Integer | nil,
        settlement_tax: Integer | nil,
        status: Dodopayments::IntentStatus | nil,
        subscription_id: String | nil,
        tax: Integer | nil,
        terms_accepted_at: Time | nil,
        three_ds_flow: Dodopayments::ThreeDSFlow | nil,
        three_ds_status: Dodopayments::ThreeDSStatus | nil,
        three_ds_version: String | nil,
        updated_at: Time | nil,
        upsell_journey_id: String | nil
      }
    end
  end

  def test_list
    response = @dodo_payments.payments.list

    assert_pattern do
      response => Dodopayments::Internal::DefaultPageNumberPagination
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Dodopayments::Models::PaymentListResponse
    end

    assert_pattern do
      row => {
        billing_country: Dodopayments::CountryCode,
        brand_id: String,
        created_at: Time,
        currency: Dodopayments::Currency,
        customer: Dodopayments::CustomerLimitedDetails,
        digital_products_delivered: Dodopayments::Internal::Type::Boolean,
        has_license_key: Dodopayments::Internal::Type::Boolean,
        includes_usage: Dodopayments::Internal::Type::Boolean,
        is_multi_subscription: Dodopayments::Internal::Type::Boolean,
        metadata: ^(Dodopayments::Internal::Type::HashOf[union: Dodopayments::MetadataItem]),
        payment_id: String,
        payment_provider: Dodopayments::Models::PaymentListResponse::PaymentProvider,
        retry_attempt: Integer,
        service_periods: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::SubscriptionServicePeriod]),
        subscription_ids: ^(Dodopayments::Internal::Type::ArrayOf[String]),
        total_amount: Integer,
        card_exp_month: String | nil,
        card_exp_year: String | nil,
        card_last_four: String | nil,
        card_network: String | nil,
        card_type: String | nil,
        charge_type: Dodopayments::ChargeType | nil,
        checkout_session_id: String | nil,
        dispute_status: Dodopayments::DisputeStatus | nil,
        invoice_id: String | nil,
        invoice_url: String | nil,
        payment_method: String | nil,
        payment_method_type: String | nil,
        refund_status: Dodopayments::PaymentRefundStatus | nil,
        status: Dodopayments::IntentStatus | nil,
        subscription_id: String | nil,
        three_ds_flow: Dodopayments::ThreeDSFlow | nil,
        three_ds_status: Dodopayments::ThreeDSStatus | nil,
        three_ds_version: String | nil,
        upsell_journey_id: String | nil
      }
    end
  end

  def test_cancel
    response = @dodo_payments.payments.cancel("payment_id")

    assert_pattern do
      response => Dodopayments::Payment
    end

    assert_pattern do
      response => {
        accepted_policies: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::AcceptedPolicy]),
        billing: Dodopayments::BillingAddress,
        brand_id: String,
        business_id: String,
        created_at: Time,
        currency: Dodopayments::Currency,
        customer: Dodopayments::CustomerLimitedDetails,
        digital_products_delivered: Dodopayments::Internal::Type::Boolean,
        disputes: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::Dispute]),
        includes_usage: Dodopayments::Internal::Type::Boolean,
        is_multi_subscription: Dodopayments::Internal::Type::Boolean,
        is_update_payment_method: Dodopayments::Internal::Type::Boolean,
        metadata: ^(Dodopayments::Internal::Type::HashOf[union: Dodopayments::MetadataItem]),
        payment_id: String,
        payment_provider: Dodopayments::Payment::PaymentProvider,
        refunds: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::RefundListItem]),
        retry_attempt: Integer,
        service_periods: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::SubscriptionServicePeriod]),
        settlement_amount: Integer,
        settlement_currency: Dodopayments::Currency,
        subscription_ids: ^(Dodopayments::Internal::Type::ArrayOf[String]),
        terms_accepted: Dodopayments::Internal::Type::Boolean,
        total_amount: Integer,
        card_exp_month: String | nil,
        card_exp_year: String | nil,
        card_holder_name: String | nil,
        card_issuing_country: Dodopayments::CountryCode | nil,
        card_last_four: String | nil,
        card_network: String | nil,
        card_type: String | nil,
        charge_type: Dodopayments::ChargeType | nil,
        checkout_session_id: String | nil,
        custom_field_responses: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::CustomFieldResponse]) | nil,
        discount_id: String | nil,
        discounts: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::DiscountDetail]) | nil,
        error_code: String | nil,
        error_message: String | nil,
        invoice_id: String | nil,
        invoice_url: String | nil,
        payment_link: String | nil,
        payment_method: String | nil,
        payment_method_id: String | nil,
        payment_method_type: String | nil,
        product_cart: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::Payment::ProductCart]) | nil,
        refund_status: Dodopayments::PaymentRefundStatus | nil,
        settlement_fee: Integer | nil,
        settlement_tax: Integer | nil,
        status: Dodopayments::IntentStatus | nil,
        subscription_id: String | nil,
        tax: Integer | nil,
        terms_accepted_at: Time | nil,
        three_ds_flow: Dodopayments::ThreeDSFlow | nil,
        three_ds_status: Dodopayments::ThreeDSStatus | nil,
        three_ds_version: String | nil,
        updated_at: Time | nil,
        upsell_journey_id: String | nil
      }
    end
  end

  def test_retrieve_line_items
    response = @dodo_payments.payments.retrieve_line_items("pay_gr4RizvMOXFJ6xca3y2tU")

    assert_pattern do
      response => Dodopayments::Models::PaymentRetrieveLineItemsResponse
    end

    assert_pattern do
      response => {
        currency: Dodopayments::Currency,
        items: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::Models::PaymentRetrieveLineItemsResponse::Item]),
        partial_refund_allowed: Dodopayments::Internal::Type::Boolean
      }
    end
  end

  def test_retrieve_retry_state
    response = @dodo_payments.payments.retrieve_retry_state("payment_id")

    assert_pattern do
      response => Dodopayments::ManualRetryState
    end

    assert_pattern do
      response => {
        can_retry: Dodopayments::Internal::Type::Boolean,
        sends_allowed: Integer,
        sends_used: Integer,
        automatic_retry_number: Integer | nil,
        automatic_retry_total: Integer | nil,
        next_automatic_retry_at: Time | nil,
        reason: String | nil,
        retry_available_at: Time | nil
      }
    end
  end

  def test_retry_
    response = @dodo_payments.payments.retry_("payment_id")

    assert_pattern do
      response => Dodopayments::ManualRetry
    end

    assert_pattern do
      response => {
        invoice_id: String,
        is_manual_retry: Dodopayments::Internal::Type::Boolean,
        payment_id: String,
        retry_attempt: Integer,
        sends_allowed: Integer,
        sends_used: Integer,
        retry_available_at: Time | nil,
        status: Dodopayments::IntentStatus | nil
      }
    end
  end
end

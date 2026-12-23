# frozen_string_literal: true

require_relative "../test_helper"

class Dodopayments::Test::Resources::CheckoutSessionsTest < Dodopayments::Test::ResourceTest
  def test_create_required_params
    response =
      @dodo_payments.checkout_sessions.create(product_cart: [{product_id: "product_id", quantity: 0}])

    assert_pattern do
      response => Dodopayments::CheckoutSessionResponse
    end

    assert_pattern do
      response => {
        session_id: String,
        checkout_url: String | nil,
        client_secret: String | nil,
        payment_id: String | nil,
        publishable_key: String | nil
      }
    end
  end

  def test_retrieve
    response = @dodo_payments.checkout_sessions.retrieve("cks_n010SZaY4NXc7F1ck3Tq1")

    assert_pattern do
      response => Dodopayments::CheckoutSessionStatus
    end

    assert_pattern do
      response => {
        id: String,
        created_at: Time,
        expires_at: Time,
        customer_email: String | nil,
        customer_name: String | nil,
        payment_id: String | nil,
        payment_status: Dodopayments::IntentStatus | nil
      }
    end
  end

  def test_expire
    response = @dodo_payments.checkout_sessions.expire("cks_n010SZaY4NXc7F1ck3Tq1")

    assert_pattern do
      response => Dodopayments::CheckoutSessionStatus
    end

    assert_pattern do
      response => {
        id: String,
        created_at: Time,
        expires_at: Time,
        customer_email: String | nil,
        customer_name: String | nil,
        payment_id: String | nil,
        payment_status: Dodopayments::IntentStatus | nil
      }
    end
  end

  def test_preview_required_params
    response =
      @dodo_payments.checkout_sessions.preview(product_cart: [{product_id: "product_id", quantity: 0}])

    assert_pattern do
      response => Dodopayments::Models::CheckoutSessionPreviewResponse
    end

    assert_pattern do
      response => {
        billing_country: Dodopayments::CountryCode,
        currency: Dodopayments::Currency,
        current_breakup: Dodopayments::Models::CheckoutSessionPreviewResponse::CurrentBreakup,
        is_byop: Dodopayments::Internal::Type::Boolean,
        payment_method_required: Dodopayments::Internal::Type::Boolean,
        product_cart: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::Models::CheckoutSessionPreviewResponse::ProductCart]),
        total_price: Integer,
        discount_coverage: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::DiscountCoverage]) | nil,
        discount_holds: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::Models::CheckoutSessionPreviewResponse::DiscountHold]) | nil,
        future_payments: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::FuturePayment]) | nil,
        next_billing_date: Time | nil,
        recurring_breakup: Dodopayments::Models::CheckoutSessionPreviewResponse::RecurringBreakup | nil,
        subscriptions: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::Models::CheckoutSessionPreviewResponse::Subscription]) | nil,
        tax_id_business_name: String | nil,
        tax_id_err_msg: String | nil,
        tax_id_format_name: String | nil,
        total_tax: Integer | nil,
        trial_amount: Integer | nil,
        trial_period_days: Integer | nil
      }
    end
  end
end

# frozen_string_literal: true

require_relative "../test_helper"

class Dodopayments::Test::Resources::DiscountsTest < Dodopayments::Test::ResourceTest
  def test_create_required_params
    response = @dodo_payments.discounts.create(amount: 0, type: :flat)

    assert_pattern do
      response => Dodopayments::Discount
    end

    assert_pattern do
      response => {
        amount: Integer,
        business_id: String,
        code: String,
        created_at: Time,
        customer_eligibility: Dodopayments::Discount::CustomerEligibility,
        discount_id: String,
        metadata: ^(Dodopayments::Internal::Type::HashOf[union: Dodopayments::MetadataItem]),
        preserve_on_plan_change: Dodopayments::Internal::Type::Boolean,
        restricted_to: ^(Dodopayments::Internal::Type::ArrayOf[String]),
        times_used: Integer,
        type: Dodopayments::DiscountType,
        currency_options: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::Discount::CurrencyOption]) | nil,
        expires_at: Time | nil,
        name: String | nil,
        per_customer_usage_limit: Integer | nil,
        starts_at: Time | nil,
        subscription_cycles: Integer | nil,
        times_reserved: Integer | nil,
        usage_limit: Integer | nil
      }
    end
  end

  def test_retrieve
    response = @dodo_payments.discounts.retrieve("dsc_qxxEmg5PuM1uNTE0LgkP9")

    assert_pattern do
      response => Dodopayments::Discount
    end

    assert_pattern do
      response => {
        amount: Integer,
        business_id: String,
        code: String,
        created_at: Time,
        customer_eligibility: Dodopayments::Discount::CustomerEligibility,
        discount_id: String,
        metadata: ^(Dodopayments::Internal::Type::HashOf[union: Dodopayments::MetadataItem]),
        preserve_on_plan_change: Dodopayments::Internal::Type::Boolean,
        restricted_to: ^(Dodopayments::Internal::Type::ArrayOf[String]),
        times_used: Integer,
        type: Dodopayments::DiscountType,
        currency_options: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::Discount::CurrencyOption]) | nil,
        expires_at: Time | nil,
        name: String | nil,
        per_customer_usage_limit: Integer | nil,
        starts_at: Time | nil,
        subscription_cycles: Integer | nil,
        times_reserved: Integer | nil,
        usage_limit: Integer | nil
      }
    end
  end

  def test_update
    response = @dodo_payments.discounts.update("dsc_qxxEmg5PuM1uNTE0LgkP9")

    assert_pattern do
      response => Dodopayments::Discount
    end

    assert_pattern do
      response => {
        amount: Integer,
        business_id: String,
        code: String,
        created_at: Time,
        customer_eligibility: Dodopayments::Discount::CustomerEligibility,
        discount_id: String,
        metadata: ^(Dodopayments::Internal::Type::HashOf[union: Dodopayments::MetadataItem]),
        preserve_on_plan_change: Dodopayments::Internal::Type::Boolean,
        restricted_to: ^(Dodopayments::Internal::Type::ArrayOf[String]),
        times_used: Integer,
        type: Dodopayments::DiscountType,
        currency_options: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::Discount::CurrencyOption]) | nil,
        expires_at: Time | nil,
        name: String | nil,
        per_customer_usage_limit: Integer | nil,
        starts_at: Time | nil,
        subscription_cycles: Integer | nil,
        times_reserved: Integer | nil,
        usage_limit: Integer | nil
      }
    end
  end

  def test_list
    response = @dodo_payments.discounts.list

    assert_pattern do
      response => Dodopayments::Internal::DefaultPageNumberPagination
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Dodopayments::Discount
    end

    assert_pattern do
      row => {
        amount: Integer,
        business_id: String,
        code: String,
        created_at: Time,
        customer_eligibility: Dodopayments::Discount::CustomerEligibility,
        discount_id: String,
        metadata: ^(Dodopayments::Internal::Type::HashOf[union: Dodopayments::MetadataItem]),
        preserve_on_plan_change: Dodopayments::Internal::Type::Boolean,
        restricted_to: ^(Dodopayments::Internal::Type::ArrayOf[String]),
        times_used: Integer,
        type: Dodopayments::DiscountType,
        currency_options: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::Discount::CurrencyOption]) | nil,
        expires_at: Time | nil,
        name: String | nil,
        per_customer_usage_limit: Integer | nil,
        starts_at: Time | nil,
        subscription_cycles: Integer | nil,
        times_reserved: Integer | nil,
        usage_limit: Integer | nil
      }
    end
  end

  def test_delete
    response = @dodo_payments.discounts.delete("dsc_qxxEmg5PuM1uNTE0LgkP9")

    assert_pattern do
      response => nil
    end
  end

  def test_retrieve_by_code
    response = @dodo_payments.discounts.retrieve_by_code("code")

    assert_pattern do
      response => Dodopayments::Discount
    end

    assert_pattern do
      response => {
        amount: Integer,
        business_id: String,
        code: String,
        created_at: Time,
        customer_eligibility: Dodopayments::Discount::CustomerEligibility,
        discount_id: String,
        metadata: ^(Dodopayments::Internal::Type::HashOf[union: Dodopayments::MetadataItem]),
        preserve_on_plan_change: Dodopayments::Internal::Type::Boolean,
        restricted_to: ^(Dodopayments::Internal::Type::ArrayOf[String]),
        times_used: Integer,
        type: Dodopayments::DiscountType,
        currency_options: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::Discount::CurrencyOption]) | nil,
        expires_at: Time | nil,
        name: String | nil,
        per_customer_usage_limit: Integer | nil,
        starts_at: Time | nil,
        subscription_cycles: Integer | nil,
        times_reserved: Integer | nil,
        usage_limit: Integer | nil
      }
    end
  end

  def test_retrieve_reservations
    response = @dodo_payments.discounts.retrieve_reservations("dsc_qxxEmg5PuM1uNTE0LgkP9")

    assert_pattern do
      response => Dodopayments::Models::DiscountRetrieveReservationsResponse
    end

    assert_pattern do
      response => {
        items: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::Models::DiscountRetrieveReservationsResponse::Item])
      }
    end
  end
end

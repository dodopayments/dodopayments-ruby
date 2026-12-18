# frozen_string_literal: true

require_relative "../test_helper"

class Dodopayments::Test::Resources::LicenseKeysTest < Dodopayments::Test::ResourceTest
  def test_create_required_params
    response =
      @dodo_payments.license_keys.create(customer_id: "customer_id", key: "key", product_id: "product_id")

    assert_pattern do
      response => Dodopayments::LicenseKey
    end

    assert_pattern do
      response => {
        id: String,
        brand_id: String,
        business_id: String,
        created_at: Time,
        customer_id: String,
        instances_count: Integer,
        key: String,
        product_id: String,
        source: Dodopayments::LicenseKey::Source,
        status: Dodopayments::LicenseKeyStatus,
        activations_limit: Integer | nil,
        expires_at: Time | nil,
        external_license_id: String | nil,
        payment_id: String | nil,
        subscription_id: String | nil
      }
    end
  end

  def test_retrieve
    response = @dodo_payments.license_keys.retrieve("lic_7namTC0VcgrnzrF3GTSwB")

    assert_pattern do
      response => Dodopayments::LicenseKey
    end

    assert_pattern do
      response => {
        id: String,
        brand_id: String,
        business_id: String,
        created_at: Time,
        customer_id: String,
        instances_count: Integer,
        key: String,
        product_id: String,
        source: Dodopayments::LicenseKey::Source,
        status: Dodopayments::LicenseKeyStatus,
        activations_limit: Integer | nil,
        expires_at: Time | nil,
        external_license_id: String | nil,
        payment_id: String | nil,
        subscription_id: String | nil
      }
    end
  end

  def test_update
    response = @dodo_payments.license_keys.update("lic_7namTC0VcgrnzrF3GTSwB")

    assert_pattern do
      response => Dodopayments::LicenseKey
    end

    assert_pattern do
      response => {
        id: String,
        brand_id: String,
        business_id: String,
        created_at: Time,
        customer_id: String,
        instances_count: Integer,
        key: String,
        product_id: String,
        source: Dodopayments::LicenseKey::Source,
        status: Dodopayments::LicenseKeyStatus,
        activations_limit: Integer | nil,
        expires_at: Time | nil,
        external_license_id: String | nil,
        payment_id: String | nil,
        subscription_id: String | nil
      }
    end
  end

  def test_list
    response = @dodo_payments.license_keys.list

    assert_pattern do
      response => Dodopayments::Internal::DefaultPageNumberPagination
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Dodopayments::LicenseKey
    end

    assert_pattern do
      row => {
        id: String,
        brand_id: String,
        business_id: String,
        created_at: Time,
        customer_id: String,
        instances_count: Integer,
        key: String,
        product_id: String,
        source: Dodopayments::LicenseKey::Source,
        status: Dodopayments::LicenseKeyStatus,
        activations_limit: Integer | nil,
        expires_at: Time | nil,
        external_license_id: String | nil,
        payment_id: String | nil,
        subscription_id: String | nil
      }
    end
  end
end

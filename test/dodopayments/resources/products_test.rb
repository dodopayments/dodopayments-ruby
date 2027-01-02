# frozen_string_literal: true

require_relative "../test_helper"

class Dodopayments::Test::Resources::ProductsTest < Dodopayments::Test::ResourceTest
  def test_create_required_params
    response =
      @dodo_payments.products.create(
        name: "name",
        price: {currency: :AED, price: 0, type: :one_time_price},
        tax_category: :digital_products
      )

    assert_pattern do
      response => Dodopayments::Product
    end

    assert_pattern do
      response => {
        brand_id: String,
        business_id: String,
        created_at: Time,
        credit_entitlements: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::CreditEntitlementMappingResponse]),
        entitlements: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::ProductEntitlementSummary]),
        is_recurring: Dodopayments::Internal::Type::Boolean,
        license_key_enabled: Dodopayments::Internal::Type::Boolean,
        metadata: ^(Dodopayments::Internal::Type::HashOf[union: Dodopayments::MetadataItem]),
        price: Dodopayments::Price,
        product_id: String,
        tax_category: Dodopayments::TaxCategory,
        updated_at: Time,
        addons: ^(Dodopayments::Internal::Type::ArrayOf[String]) | nil,
        description: String | nil,
        digital_product_delivery: Dodopayments::Product::DigitalProductDelivery | nil,
        image: String | nil,
        license_key_activation_message: String | nil,
        license_key_activations_limit: Integer | nil,
        license_key_duration: Dodopayments::LicenseKeyDuration | nil,
        name: String | nil,
        pricing_mode: Dodopayments::Products::PricingMode | nil,
        product_collection_id: String | nil,
        receipt_note: String | nil
      }
    end
  end

  def test_retrieve
    response = @dodo_payments.products.retrieve("pdt_R8AWMPiV8RyJElcCKvAID")

    assert_pattern do
      response => Dodopayments::Product
    end

    assert_pattern do
      response => {
        brand_id: String,
        business_id: String,
        created_at: Time,
        credit_entitlements: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::CreditEntitlementMappingResponse]),
        entitlements: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::ProductEntitlementSummary]),
        is_recurring: Dodopayments::Internal::Type::Boolean,
        license_key_enabled: Dodopayments::Internal::Type::Boolean,
        metadata: ^(Dodopayments::Internal::Type::HashOf[union: Dodopayments::MetadataItem]),
        price: Dodopayments::Price,
        product_id: String,
        tax_category: Dodopayments::TaxCategory,
        updated_at: Time,
        addons: ^(Dodopayments::Internal::Type::ArrayOf[String]) | nil,
        description: String | nil,
        digital_product_delivery: Dodopayments::Product::DigitalProductDelivery | nil,
        image: String | nil,
        license_key_activation_message: String | nil,
        license_key_activations_limit: Integer | nil,
        license_key_duration: Dodopayments::LicenseKeyDuration | nil,
        name: String | nil,
        pricing_mode: Dodopayments::Products::PricingMode | nil,
        product_collection_id: String | nil,
        receipt_note: String | nil
      }
    end
  end

  def test_update
    response = @dodo_payments.products.update("pdt_R8AWMPiV8RyJElcCKvAID")

    assert_pattern do
      response => nil
    end
  end

  def test_list
    response = @dodo_payments.products.list

    assert_pattern do
      response => Dodopayments::Internal::DefaultPageNumberPagination
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Dodopayments::Models::ProductListResponse
    end

    assert_pattern do
      row => {
        brand_id: String,
        business_id: String,
        created_at: Time,
        entitlements: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::ProductEntitlementSummary]),
        is_recurring: Dodopayments::Internal::Type::Boolean,
        metadata: ^(Dodopayments::Internal::Type::HashOf[union: Dodopayments::MetadataItem]),
        product_id: String,
        tax_category: Dodopayments::TaxCategory,
        updated_at: Time,
        currency: Dodopayments::Currency | nil,
        description: String | nil,
        image: String | nil,
        name: String | nil,
        price: Integer | nil,
        price_detail: Dodopayments::Price | nil,
        pricing_mode: Dodopayments::Products::PricingMode | nil,
        tax_inclusive: Dodopayments::Internal::Type::Boolean | nil
      }
    end
  end

  def test_archive
    response = @dodo_payments.products.archive("pdt_R8AWMPiV8RyJElcCKvAID")

    assert_pattern do
      response => nil
    end
  end

  def test_unarchive
    response = @dodo_payments.products.unarchive("pdt_R8AWMPiV8RyJElcCKvAID")

    assert_pattern do
      response => nil
    end
  end

  def test_update_files_required_params
    response = @dodo_payments.products.update_files("pdt_R8AWMPiV8RyJElcCKvAID", file_name: "file_name")

    assert_pattern do
      response => Dodopayments::Models::ProductUpdateFilesResponse
    end

    assert_pattern do
      response => {
        file_id: String,
        url: String
      }
    end
  end
end

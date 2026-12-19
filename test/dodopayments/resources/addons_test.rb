# frozen_string_literal: true

require_relative "../test_helper"

class Dodopayments::Test::Resources::AddonsTest < Dodopayments::Test::ResourceTest
  def test_create_required_params
    response = @dodo_payments.addons.create(currency: :AED, name: "name", tax_category: :digital_products)

    assert_pattern do
      response => Dodopayments::AddonResponse
    end

    assert_pattern do
      response => {
        id: String,
        business_id: String,
        created_at: Time,
        currency: Dodopayments::Currency,
        min_quantity: Integer,
        name: String,
        price: Integer,
        pricing_model: Dodopayments::AddonPricingModel,
        tax_category: Dodopayments::TaxCategory,
        trial_billing: Dodopayments::AddonTrialBilling,
        updated_at: Time,
        description: String | nil,
        image: String | nil,
        max_quantity: Integer | nil,
        price_tiers: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::AddonPriceTier]) | nil
      }
    end
  end

  def test_retrieve
    response = @dodo_payments.addons.retrieve("adn_NX1zdqW4Hbivsqz8vI9dc")

    assert_pattern do
      response => Dodopayments::AddonResponse
    end

    assert_pattern do
      response => {
        id: String,
        business_id: String,
        created_at: Time,
        currency: Dodopayments::Currency,
        min_quantity: Integer,
        name: String,
        price: Integer,
        pricing_model: Dodopayments::AddonPricingModel,
        tax_category: Dodopayments::TaxCategory,
        trial_billing: Dodopayments::AddonTrialBilling,
        updated_at: Time,
        description: String | nil,
        image: String | nil,
        max_quantity: Integer | nil,
        price_tiers: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::AddonPriceTier]) | nil
      }
    end
  end

  def test_update
    response = @dodo_payments.addons.update("adn_NX1zdqW4Hbivsqz8vI9dc")

    assert_pattern do
      response => Dodopayments::AddonResponse
    end

    assert_pattern do
      response => {
        id: String,
        business_id: String,
        created_at: Time,
        currency: Dodopayments::Currency,
        min_quantity: Integer,
        name: String,
        price: Integer,
        pricing_model: Dodopayments::AddonPricingModel,
        tax_category: Dodopayments::TaxCategory,
        trial_billing: Dodopayments::AddonTrialBilling,
        updated_at: Time,
        description: String | nil,
        image: String | nil,
        max_quantity: Integer | nil,
        price_tiers: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::AddonPriceTier]) | nil
      }
    end
  end

  def test_list
    response = @dodo_payments.addons.list

    assert_pattern do
      response => Dodopayments::Internal::DefaultPageNumberPagination
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Dodopayments::AddonResponse
    end

    assert_pattern do
      row => {
        id: String,
        business_id: String,
        created_at: Time,
        currency: Dodopayments::Currency,
        min_quantity: Integer,
        name: String,
        price: Integer,
        pricing_model: Dodopayments::AddonPricingModel,
        tax_category: Dodopayments::TaxCategory,
        trial_billing: Dodopayments::AddonTrialBilling,
        updated_at: Time,
        description: String | nil,
        image: String | nil,
        max_quantity: Integer | nil,
        price_tiers: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::AddonPriceTier]) | nil
      }
    end
  end

  def test_delete
    response = @dodo_payments.addons.delete("adn_NX1zdqW4Hbivsqz8vI9dc")

    assert_pattern do
      response => nil
    end
  end

  def test_unarchive
    response = @dodo_payments.addons.unarchive("adn_NX1zdqW4Hbivsqz8vI9dc")

    assert_pattern do
      response => nil
    end
  end

  def test_update_images
    response = @dodo_payments.addons.update_images("adn_NX1zdqW4Hbivsqz8vI9dc")

    assert_pattern do
      response => Dodopayments::Models::AddonUpdateImagesResponse
    end

    assert_pattern do
      response => {
        image_id: String,
        url: String
      }
    end
  end
end

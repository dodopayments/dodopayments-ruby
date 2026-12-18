# frozen_string_literal: true

require_relative "../test_helper"

class Dodopayments::Test::Resources::BrandsTest < Dodopayments::Test::ResourceTest
  def test_create
    response = @dodo_payments.brands.create

    assert_pattern do
      response => Dodopayments::Brand
    end

    assert_pattern do
      response => {
        brand_id: String,
        business_id: String,
        enabled: Dodopayments::Internal::Type::Boolean,
        statement_descriptor: String,
        verification_enabled: Dodopayments::Internal::Type::Boolean,
        verification_status: Dodopayments::Brand::VerificationStatus,
        archived_at: Time | nil,
        description: String | nil,
        image: String | nil,
        name: String | nil,
        reason_for_hold: String | nil,
        support_email: String | nil,
        url: String | nil
      }
    end
  end

  def test_retrieve
    response = @dodo_payments.brands.retrieve("brnd_8dFiAW42v28JzhlVSocjq")

    assert_pattern do
      response => Dodopayments::Brand
    end

    assert_pattern do
      response => {
        brand_id: String,
        business_id: String,
        enabled: Dodopayments::Internal::Type::Boolean,
        statement_descriptor: String,
        verification_enabled: Dodopayments::Internal::Type::Boolean,
        verification_status: Dodopayments::Brand::VerificationStatus,
        archived_at: Time | nil,
        description: String | nil,
        image: String | nil,
        name: String | nil,
        reason_for_hold: String | nil,
        support_email: String | nil,
        url: String | nil
      }
    end
  end

  def test_update
    response = @dodo_payments.brands.update("brnd_8dFiAW42v28JzhlVSocjq")

    assert_pattern do
      response => Dodopayments::Brand
    end

    assert_pattern do
      response => {
        brand_id: String,
        business_id: String,
        enabled: Dodopayments::Internal::Type::Boolean,
        statement_descriptor: String,
        verification_enabled: Dodopayments::Internal::Type::Boolean,
        verification_status: Dodopayments::Brand::VerificationStatus,
        archived_at: Time | nil,
        description: String | nil,
        image: String | nil,
        name: String | nil,
        reason_for_hold: String | nil,
        support_email: String | nil,
        url: String | nil
      }
    end
  end

  def test_list
    response = @dodo_payments.brands.list

    assert_pattern do
      response => Dodopayments::Models::BrandListResponse
    end

    assert_pattern do
      response => {
        items: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::Brand]),
        website_domains: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::Models::BrandListResponse::WebsiteDomain]) | nil
      }
    end
  end

  def test_archive
    response = @dodo_payments.brands.archive("brnd_8dFiAW42v28JzhlVSocjq")

    assert_pattern do
      response => Dodopayments::Models::BrandArchiveResponse
    end

    assert_pattern do
      response => {
        archived_at: Time,
        brand_id: String,
        collections_moved: Integer,
        products_moved: Integer,
        subscriptions_moved: Integer,
        website_domains_moved: Integer,
        moved_to_brand_id: String | nil
      }
    end
  end

  def test_update_images
    response = @dodo_payments.brands.update_images("brnd_8dFiAW42v28JzhlVSocjq")

    assert_pattern do
      response => Dodopayments::Models::BrandUpdateImagesResponse
    end

    assert_pattern do
      response => {
        image_id: String,
        url: String
      }
    end
  end
end

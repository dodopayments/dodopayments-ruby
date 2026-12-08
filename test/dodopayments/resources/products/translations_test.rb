# frozen_string_literal: true

require_relative "../../test_helper"

class Dodopayments::Test::Resources::Products::TranslationsTest < Dodopayments::Test::ResourceTest
  def test_update_required_params
    response = @dodo_payments.products.translations.update(:ar, id: "id")

    assert_pattern do
      response => Dodopayments::Products::ProductTranslation
    end

    assert_pattern do
      response => {
        locale: Dodopayments::Locale,
        updated_at: Time,
        description: String | nil,
        name: String | nil,
        receipt_note: String | nil
      }
    end
  end

  def test_list
    response = @dodo_payments.products.translations.list("id")

    assert_pattern do
      response => Dodopayments::Products::ProductTranslationsListResponse
    end

    assert_pattern do
      response => {
        items: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::Products::ProductTranslation])
      }
    end
  end

  def test_delete_required_params
    response = @dodo_payments.products.translations.delete(:ar, id: "id")

    assert_pattern do
      response => nil
    end
  end
end

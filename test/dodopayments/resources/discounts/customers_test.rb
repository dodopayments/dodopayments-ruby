# frozen_string_literal: true

require_relative "../../test_helper"

class Dodopayments::Test::Resources::Discounts::CustomersTest < Dodopayments::Test::ResourceTest
  def test_list
    response = @dodo_payments.discounts.customers.list("discount_id")

    assert_pattern do
      response => Dodopayments::Internal::DefaultPageNumberPagination
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Dodopayments::Discounts::DiscountCustomer
    end

    assert_pattern do
      row => {
        customer_id: String
      }
    end
  end

  def test_attach_required_params
    response = @dodo_payments.discounts.customers.attach("discount_id", customer_ids: ["string"])

    assert_pattern do
      response => Dodopayments::Models::Discounts::CustomerAttachResponse
    end

    assert_pattern do
      response => {
        items: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::Discounts::DiscountCustomer])
      }
    end
  end

  def test_detach_required_params
    response = @dodo_payments.discounts.customers.detach("customer_id", discount_id: "discount_id")

    assert_pattern do
      response => nil
    end
  end
end

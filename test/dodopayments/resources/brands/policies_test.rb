# frozen_string_literal: true

require_relative "../../test_helper"

class Dodopayments::Test::Resources::Brands::PoliciesTest < Dodopayments::Test::ResourceTest
  def test_retrieve
    response = @dodo_payments.brands.policies.retrieve("brnd_8dFiAW42v28JzhlVSocjq")

    assert_pattern do
      response => Dodopayments::Brands::BrandPolicies
    end

    assert_pattern do
      response => {
        brand_id: String,
        policies: Dodopayments::Brands::BrandPolicies::Policies,
        updated_at: Time
      }
    end
  end

  def test_update_required_params
    response =
      @dodo_payments.brands.policies.update(
        "brnd_8dFiAW42v28JzhlVSocjq",
        terms_of_service: "terms_of_service"
      )

    assert_pattern do
      response => Dodopayments::Brands::BrandPolicies
    end

    assert_pattern do
      response => {
        brand_id: String,
        policies: Dodopayments::Brands::BrandPolicies::Policies,
        updated_at: Time
      }
    end
  end
end

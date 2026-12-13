# frozen_string_literal: true

require_relative "../test_helper"

class Dodopayments::Test::Resources::MeTest < Dodopayments::Test::ResourceTest
  def test_retrieve
    response = @dodo_payments.me.retrieve

    assert_pattern do
      response => Dodopayments::MeResponse
    end

    assert_pattern do
      response => {
        business_id: String,
        credential: Dodopayments::MeCredential,
        live_mode: Dodopayments::Internal::Type::Boolean,
        business_name: String | nil
      }
    end
  end
end

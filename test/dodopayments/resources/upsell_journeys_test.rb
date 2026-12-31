# frozen_string_literal: true

require_relative "../test_helper"

class Dodopayments::Test::Resources::UpsellJourneysTest < Dodopayments::Test::ResourceTest
  def test_retrieve
    response = @dodo_payments.upsell_journeys.retrieve("id")

    assert_pattern do
      response => Dodopayments::UpsellJourney
    end

    assert_pattern do
      response => {
        id: String,
        created_at: Time,
        customer_id: String,
        expires_at: Time,
        first_payment_id: String,
        funnel_id: String,
        status: Dodopayments::UpsellJourneyStatus,
        steps: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::UpsellJourneyStep]),
        version_no: Integer
      }
    end
  end
end

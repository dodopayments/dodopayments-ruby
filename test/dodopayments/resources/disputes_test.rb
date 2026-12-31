# frozen_string_literal: true

require_relative "../test_helper"

class Dodopayments::Test::Resources::DisputesTest < Dodopayments::Test::ResourceTest
  def test_retrieve
    response = @dodo_payments.disputes.retrieve("dispute_id")

    assert_pattern do
      response => Dodopayments::GetDispute
    end

    assert_pattern do
      response => {
        accepted_policies: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::AcceptedPolicy]),
        amount: String,
        brand_id: String,
        business_id: String,
        created_at: Time,
        currency: String,
        customer: Dodopayments::CustomerLimitedDetails,
        dispute_id: String,
        dispute_stage: Dodopayments::DisputeStage,
        dispute_status: Dodopayments::DisputeStatus,
        payment_id: String,
        payment_provider: Dodopayments::GetDispute::PaymentProvider,
        respond_by: Time,
        draft_updated_at: Time | nil,
        fee: Dodopayments::FeeAmount | nil,
        is_resolved_by_rdr: Dodopayments::Internal::Type::Boolean | nil,
        network: String | nil,
        network_reason_code: String | nil,
        reason: String | nil,
        reason_title: String | nil,
        remarks: String | nil,
        terms_accepted_at: Time | nil
      }
    end
  end

  def test_list
    response = @dodo_payments.disputes.list

    assert_pattern do
      response => Dodopayments::Internal::DefaultPageNumberPagination
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Dodopayments::Models::DisputeListResponse
    end

    assert_pattern do
      row => {
        amount: String,
        business_id: String,
        created_at: Time,
        currency: String,
        dispute_id: String,
        dispute_stage: Dodopayments::DisputeStage,
        dispute_status: Dodopayments::DisputeStatus,
        payment_id: String,
        payment_provider: Dodopayments::Models::DisputeListResponse::PaymentProvider,
        respond_by: Time,
        customer_email: String | nil,
        draft_updated_at: Time | nil,
        is_resolved_by_rdr: Dodopayments::Internal::Type::Boolean | nil,
        network: String | nil,
        network_reason_code: String | nil,
        reason_title: String | nil
      }
    end
  end

  def test_accept
    response = @dodo_payments.disputes.accept("dispute_id")

    assert_pattern do
      response => Dodopayments::GetDispute
    end

    assert_pattern do
      response => {
        accepted_policies: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::AcceptedPolicy]),
        amount: String,
        brand_id: String,
        business_id: String,
        created_at: Time,
        currency: String,
        customer: Dodopayments::CustomerLimitedDetails,
        dispute_id: String,
        dispute_stage: Dodopayments::DisputeStage,
        dispute_status: Dodopayments::DisputeStatus,
        payment_id: String,
        payment_provider: Dodopayments::GetDispute::PaymentProvider,
        respond_by: Time,
        draft_updated_at: Time | nil,
        fee: Dodopayments::FeeAmount | nil,
        is_resolved_by_rdr: Dodopayments::Internal::Type::Boolean | nil,
        network: String | nil,
        network_reason_code: String | nil,
        reason: String | nil,
        reason_title: String | nil,
        remarks: String | nil,
        terms_accepted_at: Time | nil
      }
    end
  end

  def test_challenge
    response = @dodo_payments.disputes.challenge("dispute_id")

    assert_pattern do
      response => Dodopayments::GetDispute
    end

    assert_pattern do
      response => {
        accepted_policies: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::AcceptedPolicy]),
        amount: String,
        brand_id: String,
        business_id: String,
        created_at: Time,
        currency: String,
        customer: Dodopayments::CustomerLimitedDetails,
        dispute_id: String,
        dispute_stage: Dodopayments::DisputeStage,
        dispute_status: Dodopayments::DisputeStatus,
        payment_id: String,
        payment_provider: Dodopayments::GetDispute::PaymentProvider,
        respond_by: Time,
        draft_updated_at: Time | nil,
        fee: Dodopayments::FeeAmount | nil,
        is_resolved_by_rdr: Dodopayments::Internal::Type::Boolean | nil,
        network: String | nil,
        network_reason_code: String | nil,
        reason: String | nil,
        reason_title: String | nil,
        remarks: String | nil,
        terms_accepted_at: Time | nil
      }
    end
  end
end

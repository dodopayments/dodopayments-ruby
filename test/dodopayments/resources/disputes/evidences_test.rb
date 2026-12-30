# frozen_string_literal: true

require_relative "../../test_helper"

class Dodopayments::Test::Resources::Disputes::EvidencesTest < Dodopayments::Test::ResourceTest
  def test_retrieve_required_params
    response =
      @dodo_payments.disputes.evidences.retrieve(
        "182bd5e5-6e1a-4fe4-a799-aa6d9a6ab26e",
        dispute_id: "dispute_id"
      )

    assert_pattern do
      response => Dodopayments::Disputes::DisputeEvidence
    end

    assert_pattern do
      response => {
        id: String,
        created_at: Time,
        files: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::Disputes::DisputeEvidenceFile]),
        access_log_id: String | nil,
        dispute_id: String | nil,
        evidence_doc_id: String | nil,
        product_service_details: String | nil,
        product_type: String | nil,
        reason_to_win: String | nil,
        remarks: String | nil
      }
    end
  end

  def test_list
    response = @dodo_payments.disputes.evidences.list("dispute_id")

    assert_pattern do
      response => Dodopayments::Internal::DefaultPageNumberPagination
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Dodopayments::Disputes::DisputeEvidence
    end

    assert_pattern do
      row => {
        id: String,
        created_at: Time,
        files: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::Disputes::DisputeEvidenceFile]),
        access_log_id: String | nil,
        dispute_id: String | nil,
        evidence_doc_id: String | nil,
        product_service_details: String | nil,
        product_type: String | nil,
        reason_to_win: String | nil,
        remarks: String | nil
      }
    end
  end
end

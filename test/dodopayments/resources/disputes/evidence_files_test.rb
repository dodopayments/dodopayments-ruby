# frozen_string_literal: true

require_relative "../../test_helper"

class Dodopayments::Test::Resources::Disputes::EvidenceFilesTest < Dodopayments::Test::ResourceTest
  def test_create
    response = @dodo_payments.disputes.evidence_files.create("dispute_id")

    assert_pattern do
      response => Dodopayments::Disputes::EvidenceFileUpload
    end

    assert_pattern do
      response => {
        expires_at: Time,
        file_id: String,
        upload_url: String
      }
    end
  end
end

# frozen_string_literal: true

require_relative "../test_helper"

class Dodopayments::Test::Resources::AuditLogsTest < Dodopayments::Test::ResourceTest
  def test_retrieve
    response = @dodo_payments.audit_logs.retrieve("id")

    assert_pattern do
      response => Dodopayments::AuditEntry
    end

    assert_pattern do
      response => {
        id: String,
        action: String,
        actor: Dodopayments::AuditEntry::Actor,
        category: String,
        changes: Dodopayments::Internal::Type::Unknown,
        context: Dodopayments::AuditEntry::Context,
        created_at: Time,
        device: Dodopayments::AuditEntry::Device,
        ip: Dodopayments::AuditEntry::IP,
        log: Dodopayments::AuditEntry::Log,
        object_ids: ^(Dodopayments::Internal::Type::ArrayOf[String]),
        request: Dodopayments::AuditEntry::Request,
        status: Dodopayments::AuditEntry::Status,
        summary: String,
        surface: Dodopayments::AuditEntry::Surface,
        error: Dodopayments::AuditEntry::Error | nil,
        response: Dodopayments::AuditEntry::Response | nil
      }
    end
  end

  def test_list
    response = @dodo_payments.audit_logs.list

    assert_pattern do
      response => Dodopayments::Internal::ItemsCursorPagination
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Dodopayments::AuditEntry
    end

    assert_pattern do
      row => {
        id: String,
        action: String,
        actor: Dodopayments::AuditEntry::Actor,
        category: String,
        changes: Dodopayments::Internal::Type::Unknown,
        context: Dodopayments::AuditEntry::Context,
        created_at: Time,
        device: Dodopayments::AuditEntry::Device,
        ip: Dodopayments::AuditEntry::IP,
        log: Dodopayments::AuditEntry::Log,
        object_ids: ^(Dodopayments::Internal::Type::ArrayOf[String]),
        request: Dodopayments::AuditEntry::Request,
        status: Dodopayments::AuditEntry::Status,
        summary: String,
        surface: Dodopayments::AuditEntry::Surface,
        error: Dodopayments::AuditEntry::Error | nil,
        response: Dodopayments::AuditEntry::Response | nil
      }
    end
  end
end

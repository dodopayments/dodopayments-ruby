# frozen_string_literal: true

require_relative "../test_helper"

class Dodopayments::Test::Resources::UpsellFunnelsTest < Dodopayments::Test::ResourceTest
  def test_create_required_params
    response = @dodo_payments.upsell_funnels.create(name: "name")

    assert_pattern do
      response => Dodopayments::UpsellFunnel
    end

    assert_pattern do
      response => {
        id: String,
        created_at: Time,
        name: String,
        status: Dodopayments::UpsellFunnelStatus,
        updated_at: Time,
        draft: Dodopayments::UpsellFunnelVersion | nil,
        live_version: Dodopayments::UpsellFunnelVersion | nil
      }
    end
  end

  def test_retrieve
    response = @dodo_payments.upsell_funnels.retrieve("id")

    assert_pattern do
      response => Dodopayments::UpsellFunnel
    end

    assert_pattern do
      response => {
        id: String,
        created_at: Time,
        name: String,
        status: Dodopayments::UpsellFunnelStatus,
        updated_at: Time,
        draft: Dodopayments::UpsellFunnelVersion | nil,
        live_version: Dodopayments::UpsellFunnelVersion | nil
      }
    end
  end

  def test_update_required_params
    response = @dodo_payments.upsell_funnels.update("id", name: "name")

    assert_pattern do
      response => Dodopayments::UpsellFunnel
    end

    assert_pattern do
      response => {
        id: String,
        created_at: Time,
        name: String,
        status: Dodopayments::UpsellFunnelStatus,
        updated_at: Time,
        draft: Dodopayments::UpsellFunnelVersion | nil,
        live_version: Dodopayments::UpsellFunnelVersion | nil
      }
    end
  end

  def test_list
    response = @dodo_payments.upsell_funnels.list

    assert_pattern do
      response => Dodopayments::Internal::DefaultPageNumberPagination
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Dodopayments::UpsellFunnelListItem
    end

    assert_pattern do
      row => {
        id: String,
        created_at: Time,
        has_draft: Dodopayments::Internal::Type::Boolean,
        name: String,
        offer_count: Integer,
        status: Dodopayments::UpsellFunnelStatus,
        triggers: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::UpsellTriggerSummary]),
        updated_at: Time,
        live_version_id: String | nil
      }
    end
  end

  def test_archive
    response = @dodo_payments.upsell_funnels.archive("id")

    assert_pattern do
      response => Dodopayments::UpsellFunnel
    end

    assert_pattern do
      response => {
        id: String,
        created_at: Time,
        name: String,
        status: Dodopayments::UpsellFunnelStatus,
        updated_at: Time,
        draft: Dodopayments::UpsellFunnelVersion | nil,
        live_version: Dodopayments::UpsellFunnelVersion | nil
      }
    end
  end

  def test_publish
    response = @dodo_payments.upsell_funnels.publish("id")

    assert_pattern do
      response => Dodopayments::UpsellFunnel
    end

    assert_pattern do
      response => {
        id: String,
        created_at: Time,
        name: String,
        status: Dodopayments::UpsellFunnelStatus,
        updated_at: Time,
        draft: Dodopayments::UpsellFunnelVersion | nil,
        live_version: Dodopayments::UpsellFunnelVersion | nil
      }
    end
  end

  def test_restore
    response = @dodo_payments.upsell_funnels.restore("id")

    assert_pattern do
      response => Dodopayments::UpsellFunnel
    end

    assert_pattern do
      response => {
        id: String,
        created_at: Time,
        name: String,
        status: Dodopayments::UpsellFunnelStatus,
        updated_at: Time,
        draft: Dodopayments::UpsellFunnelVersion | nil,
        live_version: Dodopayments::UpsellFunnelVersion | nil
      }
    end
  end

  def test_retrieve_product_options
    response = @dodo_payments.upsell_funnels.retrieve_product_options

    assert_pattern do
      response => Dodopayments::UpsellProductOptions
    end

    assert_pattern do
      response => {
        live_collections: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::UpsellLiveCollection]),
        live_products: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::UpsellLiveProduct]),
        upgrade_products: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::UpsellUpgradeProduct])
      }
    end
  end

  def test_retrieve_report
    response = @dodo_payments.upsell_funnels.retrieve_report("id")

    assert_pattern do
      response => Dodopayments::UpsellReport
    end

    assert_pattern do
      response => {
        edges: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::UpsellReportEdge]),
        journeys: Integer,
        offers: ^(Dodopayments::Internal::Type::ArrayOf[Dodopayments::UpsellReportOffer]),
        version_no: Integer
      }
    end
  end

  def test_unpublish
    response = @dodo_payments.upsell_funnels.unpublish("id")

    assert_pattern do
      response => Dodopayments::UpsellFunnel
    end

    assert_pattern do
      response => {
        id: String,
        created_at: Time,
        name: String,
        status: Dodopayments::UpsellFunnelStatus,
        updated_at: Time,
        draft: Dodopayments::UpsellFunnelVersion | nil,
        live_version: Dodopayments::UpsellFunnelVersion | nil
      }
    end
  end

  def test_update_draft_required_params
    response =
      @dodo_payments.upsell_funnels.update_draft(
        "id",
        offers: [{key: "key", kind: :purchase, product_id: "product_id"}],
        triggers: [{ref_id: "ref_id", scope: :product}]
      )

    assert_pattern do
      response => Dodopayments::UpsellFunnel
    end

    assert_pattern do
      response => {
        id: String,
        created_at: Time,
        name: String,
        status: Dodopayments::UpsellFunnelStatus,
        updated_at: Time,
        draft: Dodopayments::UpsellFunnelVersion | nil,
        live_version: Dodopayments::UpsellFunnelVersion | nil
      }
    end
  end
end

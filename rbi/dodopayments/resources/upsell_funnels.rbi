# typed: strong

module Dodopayments
  module Resources
    class UpsellFunnels
      # Adds a funnel with the status `draft` and an empty draft.
      sig do
        params(
          name: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::UpsellFunnel)
      end
      def create(
        # The name that the merchant sees. Customers do not see it.
        name:,
        request_options: {}
      )
      end

      # Gives one funnel with its live version and its draft.
      sig do
        params(
          id: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::UpsellFunnel)
      end
      def retrieve(
        # The upsell funnel ID
        id,
        request_options: {}
      )
      end

      # Changes the name of the funnel. The versions do not change.
      sig do
        params(
          id: String,
          name: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::UpsellFunnel)
      end
      def update(
        # The upsell funnel ID
        id,
        # The name that the merchant sees. Customers do not see it.
        name:,
        request_options: {}
      )
      end

      # Lists the funnels of the business, the newest first.
      sig do
        params(
          page_number: Integer,
          page_size: Integer,
          status: Dodopayments::UpsellFunnelStatus::OrSymbol,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(
          Dodopayments::Internal::DefaultPageNumberPagination[
            Dodopayments::UpsellFunnelListItem
          ]
        )
      end
      def list(
        # The default is 0, the first page.
        page_number: nil,
        # 1 to 100. The default is 10.
        page_size: nil,
        # With no status, the list has the funnels of each status.
        status: nil,
        request_options: {}
      )
      end

      # Archives the funnel. A live funnel stops its offers. The funnel keeps its offers
      # for a restore.
      sig do
        params(
          id: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::UpsellFunnel)
      end
      def archive(
        # The upsell funnel ID
        id,
        request_options: {}
      )
      end

      # Makes the draft the live version of the funnel.
      sig do
        params(
          id: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::UpsellFunnel)
      end
      def publish(
        # The upsell funnel ID
        id,
        request_options: {}
      )
      end

      # Puts an archived funnel back to `draft`.
      sig do
        params(
          id: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::UpsellFunnel)
      end
      def restore(
        # The upsell funnel ID
        id,
        request_options: {}
      )
      end

      # Gives the products and the collections that live funnels hold, and the products
      # that can be an upgrade of `upgrade_from`. A publish can still refuse a product.
      sig do
        params(
          upgrade_from: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::UpsellProductOptions)
      end
      def retrieve_product_options(
        # The trigger product of an upgrade offer. The response then has
        # `upgrade_products`.
        upgrade_from: nil,
        request_options: {}
      )
      end

      # Gives the result of each offer of one version, and the paths of the customers.
      # The counts can be some minutes late.
      sig do
        params(
          id: String,
          from: Time,
          to: Time,
          version: Integer,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::UpsellReport)
      end
      def retrieve_report(
        # The upsell funnel ID
        id,
        # The report counts the journeys that started at or after this time. The default
        # is 30 days before `to`.
        from: nil,
        # The end of the date range. The default is now, and a later time counts as now.
        # The range can have a maximum of 366 days.
        to: nil,
        # The number of a published version. The default is the live version.
        version: nil,
        request_options: {}
      )
      end

      # Stops the offers of a live funnel. The funnel goes back to `draft` and keeps its
      # offers.
      sig do
        params(
          id: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::UpsellFunnel)
      end
      def unpublish(
        # The upsell funnel ID
        id,
        request_options: {}
      )
      end

      # Replaces the draft of the funnel. The live version does not change until the
      # next publish. The response has new offer IDs, which the next request can use as
      # offer keys.
      sig do
        params(
          id: String,
          offers: T::Array[Dodopayments::UpsellDraftOffer::OrHash],
          triggers: T::Array[Dodopayments::UpsellFunnelTrigger::OrHash],
          first_offer: T.nilable(String),
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::UpsellFunnel)
      end
      def update_draft(
        # The upsell funnel ID
        id,
        offers:,
        # One or more products, or exactly one collection.
        triggers:,
        # The key of the first offer. Necessary when the draft has offers.
        first_offer: nil,
        request_options: {}
      )
      end

      # @api private
      sig { params(client: Dodopayments::Client).returns(T.attached_class) }
      def self.new(client:)
      end
    end
  end
end

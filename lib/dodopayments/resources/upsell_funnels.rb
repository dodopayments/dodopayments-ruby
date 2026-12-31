# frozen_string_literal: true

module Dodopayments
  module Resources
    class UpsellFunnels
      # Adds a funnel with the status `draft` and an empty draft.
      #
      # @overload create(name:, request_options: {})
      #
      # @param name [String] The name that the merchant sees. Customers do not see it.
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::UpsellFunnel]
      #
      # @see Dodopayments::Models::UpsellFunnelCreateParams
      def create(params)
        parsed, options = Dodopayments::UpsellFunnelCreateParams.dump_request(params)
        @client.request(
          method: :post,
          path: "upsell-funnels",
          body: parsed,
          model: Dodopayments::UpsellFunnel,
          options: options
        )
      end

      # Gives one funnel with its live version and its draft.
      #
      # @overload retrieve(id, request_options: {})
      #
      # @param id [String] The upsell funnel ID
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::UpsellFunnel]
      #
      # @see Dodopayments::Models::UpsellFunnelRetrieveParams
      def retrieve(id, params = {})
        @client.request(
          method: :get,
          path: ["upsell-funnels/%1$s", id],
          model: Dodopayments::UpsellFunnel,
          options: params[:request_options]
        )
      end

      # Changes the name of the funnel. The versions do not change.
      #
      # @overload update(id, name:, request_options: {})
      #
      # @param id [String] The upsell funnel ID
      #
      # @param name [String] The name that the merchant sees. Customers do not see it.
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::UpsellFunnel]
      #
      # @see Dodopayments::Models::UpsellFunnelUpdateParams
      def update(id, params)
        parsed, options = Dodopayments::UpsellFunnelUpdateParams.dump_request(params)
        @client.request(
          method: :patch,
          path: ["upsell-funnels/%1$s", id],
          body: parsed,
          model: Dodopayments::UpsellFunnel,
          options: options
        )
      end

      # Lists the funnels of the business, the newest first.
      #
      # @overload list(page_number: nil, page_size: nil, status: nil, request_options: {})
      #
      # @param page_number [Integer] The default is 0, the first page.
      #
      # @param page_size [Integer] 1 to 100. The default is 10.
      #
      # @param status [Symbol, Dodopayments::Models::UpsellFunnelStatus] With no status, the list has the funnels of each status.
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Internal::DefaultPageNumberPagination<Dodopayments::Models::UpsellFunnelListItem>]
      #
      # @see Dodopayments::Models::UpsellFunnelListParams
      def list(params = {})
        parsed, options = Dodopayments::UpsellFunnelListParams.dump_request(params)
        query = Dodopayments::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "upsell-funnels",
          query: query,
          page: Dodopayments::Internal::DefaultPageNumberPagination,
          model: Dodopayments::UpsellFunnelListItem,
          options: options
        )
      end

      # Archives the funnel. A live funnel stops its offers. The funnel keeps its offers
      # for a restore.
      #
      # @overload archive(id, request_options: {})
      #
      # @param id [String] The upsell funnel ID
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::UpsellFunnel]
      #
      # @see Dodopayments::Models::UpsellFunnelArchiveParams
      def archive(id, params = {})
        @client.request(
          method: :post,
          path: ["upsell-funnels/%1$s/archive", id],
          model: Dodopayments::UpsellFunnel,
          options: params[:request_options]
        )
      end

      # Makes the draft the live version of the funnel.
      #
      # @overload publish(id, request_options: {})
      #
      # @param id [String] The upsell funnel ID
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::UpsellFunnel]
      #
      # @see Dodopayments::Models::UpsellFunnelPublishParams
      def publish(id, params = {})
        @client.request(
          method: :post,
          path: ["upsell-funnels/%1$s/publish", id],
          model: Dodopayments::UpsellFunnel,
          options: params[:request_options]
        )
      end

      # Puts an archived funnel back to `draft`.
      #
      # @overload restore(id, request_options: {})
      #
      # @param id [String] The upsell funnel ID
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::UpsellFunnel]
      #
      # @see Dodopayments::Models::UpsellFunnelRestoreParams
      def restore(id, params = {})
        @client.request(
          method: :post,
          path: ["upsell-funnels/%1$s/restore", id],
          model: Dodopayments::UpsellFunnel,
          options: params[:request_options]
        )
      end

      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::UpsellFunnelRetrieveProductOptionsParams} for more
      # details.
      #
      # Gives the products and the collections that live funnels hold, and the products
      # that can be an upgrade of `upgrade_from`. A publish can still refuse a product.
      #
      # @overload retrieve_product_options(upgrade_from: nil, request_options: {})
      #
      # @param upgrade_from [String] The trigger product of an upgrade offer. The response then has `upgrade_products
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::UpsellProductOptions]
      #
      # @see Dodopayments::Models::UpsellFunnelRetrieveProductOptionsParams
      def retrieve_product_options(params = {})
        parsed, options = Dodopayments::UpsellFunnelRetrieveProductOptionsParams.dump_request(params)
        query = Dodopayments::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "upsell-funnels/product-options",
          query: query,
          model: Dodopayments::UpsellProductOptions,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::UpsellFunnelRetrieveReportParams} for more details.
      #
      # Gives the result of each offer of one version, and the paths of the customers.
      # The counts can be some minutes late.
      #
      # @overload retrieve_report(id, from: nil, to: nil, version: nil, request_options: {})
      #
      # @param id [String] The upsell funnel ID
      #
      # @param from [Time] The report counts the journeys that started at or after this time. The default i
      #
      # @param to [Time] The end of the date range. The default is now, and a later time counts as now. T
      #
      # @param version [Integer] The number of a published version. The default is the live version.
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::UpsellReport]
      #
      # @see Dodopayments::Models::UpsellFunnelRetrieveReportParams
      def retrieve_report(id, params = {})
        parsed, options = Dodopayments::UpsellFunnelRetrieveReportParams.dump_request(params)
        query = Dodopayments::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: ["upsell-funnels/%1$s/report", id],
          query: query,
          model: Dodopayments::UpsellReport,
          options: options
        )
      end

      # Stops the offers of a live funnel. The funnel goes back to `draft` and keeps its
      # offers.
      #
      # @overload unpublish(id, request_options: {})
      #
      # @param id [String] The upsell funnel ID
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::UpsellFunnel]
      #
      # @see Dodopayments::Models::UpsellFunnelUnpublishParams
      def unpublish(id, params = {})
        @client.request(
          method: :post,
          path: ["upsell-funnels/%1$s/unpublish", id],
          model: Dodopayments::UpsellFunnel,
          options: params[:request_options]
        )
      end

      # Replaces the draft of the funnel. The live version does not change until the
      # next publish. The response has new offer IDs, which the next request can use as
      # offer keys.
      #
      # @overload update_draft(id, offers:, triggers:, first_offer: nil, request_options: {})
      #
      # @param id [String] The upsell funnel ID
      #
      # @param offers [Array<Dodopayments::Models::UpsellDraftOffer>]
      #
      # @param triggers [Array<Dodopayments::Models::UpsellFunnelTrigger>] One or more products, or exactly one collection.
      #
      # @param first_offer [String, nil] The key of the first offer. Necessary when the draft has offers.
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::UpsellFunnel]
      #
      # @see Dodopayments::Models::UpsellFunnelUpdateDraftParams
      def update_draft(id, params)
        parsed, options = Dodopayments::UpsellFunnelUpdateDraftParams.dump_request(params)
        @client.request(
          method: :put,
          path: ["upsell-funnels/%1$s/draft", id],
          body: parsed,
          model: Dodopayments::UpsellFunnel,
          options: options
        )
      end

      # @api private
      #
      # @param client [Dodopayments::Client]
      def initialize(client:)
        @client = client
      end
    end
  end
end

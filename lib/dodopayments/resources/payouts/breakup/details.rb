# frozen_string_literal: true

module Dodopayments
  module Resources
    class Payouts
      class Breakup
        class Details
          # Returns paginated individual balance ledger entries for a payout. Each entry is
          # converted into the payout's currency at the rate the payout settled at. Supports
          # pagination via `page_size` (default 10, max 100) and `page_number` (default 0)
          # query parameters. A settlement batch payout shows a row in the payout currency
          # at its native amount, and a row in a different currency at the mid-market rate
          # of the payout's conversion. The `currency_conversion` line holds only the
          # conversion fee. `unattributed` is the payout amount less the sum of its rows in
          # the payout currency.
          #
          # @overload list(payout_id, page_number: nil, page_size: nil, request_options: {})
          #
          # @param payout_id [String] Id of the Payout to get breakup for
          #
          # @param page_number [Integer] Page number (0-indexed). Default: 0.
          #
          # @param page_size [Integer] Number of items per page. Default: 10, Max: 100.
          #
          # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Dodopayments::Internal::DefaultPageNumberPagination<Dodopayments::Models::Payouts::Breakup::DetailListResponse>]
          #
          # @see Dodopayments::Models::Payouts::Breakup::DetailListParams
          def list(payout_id, params = {})
            parsed, options = Dodopayments::Payouts::Breakup::DetailListParams.dump_request(params)
            query = Dodopayments::Internal::Util.encode_query_params(parsed)
            @client.request(
              method: :get,
              path: ["payouts/%1$s/breakup/details", payout_id],
              query: query,
              page: Dodopayments::Internal::DefaultPageNumberPagination,
              model: Dodopayments::Models::Payouts::Breakup::DetailListResponse,
              options: options
            )
          end

          # Downloads the complete payout breakup as a CSV file. Each row represents a
          # balance ledger entry with columns: Ledger ID, Event Type, Original Amount,
          # Original Currency, Reference Object ID, Description, Created At, USD Equivalent
          # Amount, and Payout Currency Amount. A settlement batch payout shows a row in the
          # payout currency at its native amount, and a row in a different currency at the
          # mid-market rate of the payout's conversion. The `currency_conversion` line holds
          # only the conversion fee.
          #
          # @overload download_csv(payout_id, request_options: {})
          #
          # @param payout_id [String] Id of the Payout to get breakup for
          #
          # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [nil]
          #
          # @see Dodopayments::Models::Payouts::Breakup::DetailDownloadCsvParams
          def download_csv(payout_id, params = {})
            @client.request(
              method: :get,
              path: ["payouts/%1$s/breakup/details/csv", payout_id],
              model: NilClass,
              options: params[:request_options]
            )
          end

          # Downloads the complete payout breakup as an XLSX workbook. The workbook has the
          # same 9 columns and rows as the CSV download. A null value is an empty cell. A
          # breakup over 100000 rows is refused with a 422.
          #
          # @overload download_xlsx(payout_id, request_options: {})
          #
          # @param payout_id [String] Id of the Payout to get breakup for
          #
          # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [StringIO]
          #
          # @see Dodopayments::Models::Payouts::Breakup::DetailDownloadXlsxParams
          def download_xlsx(payout_id, params = {})
            @client.request(
              method: :get,
              path: ["payouts/%1$s/breakup/details/xlsx", payout_id],
              headers: {"accept" => "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"},
              model: StringIO,
              options: params[:request_options]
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
  end
end

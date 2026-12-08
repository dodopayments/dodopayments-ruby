# typed: strong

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
          sig do
            params(
              payout_id: String,
              page_number: Integer,
              page_size: Integer,
              request_options: Dodopayments::RequestOptions::OrHash
            ).returns(
              Dodopayments::Internal::DefaultPageNumberPagination[
                Dodopayments::Models::Payouts::Breakup::DetailListResponse
              ]
            )
          end
          def list(
            # Id of the Payout to get breakup for
            payout_id,
            # Page number (0-indexed). Default: 0.
            page_number: nil,
            # Number of items per page. Default: 10, Max: 100.
            page_size: nil,
            request_options: {}
          )
          end

          # Downloads the complete payout breakup as a CSV file. Each row represents a
          # balance ledger entry with columns: Ledger ID, Event Type, Original Amount,
          # Original Currency, Reference Object ID, Description, Created At, USD Equivalent
          # Amount, and Payout Currency Amount. A settlement batch payout shows a row in the
          # payout currency at its native amount, and a row in a different currency at the
          # mid-market rate of the payout's conversion. The `currency_conversion` line holds
          # only the conversion fee.
          sig do
            params(
              payout_id: String,
              request_options: Dodopayments::RequestOptions::OrHash
            ).void
          end
          def download_csv(
            # Id of the Payout to get breakup for
            payout_id,
            request_options: {}
          )
          end

          # Downloads the complete payout breakup as an XLSX workbook. The workbook has the
          # same 9 columns and rows as the CSV download. A null value is an empty cell. A
          # breakup over 100000 rows is refused with a 422.
          sig do
            params(
              payout_id: String,
              request_options: Dodopayments::RequestOptions::OrHash
            ).returns(StringIO)
          end
          def download_xlsx(
            # Id of the Payout to get breakup for
            payout_id,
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
  end
end

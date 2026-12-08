# typed: strong

module Dodopayments
  module Resources
    class Payouts
      class Breakup
        sig { returns(Dodopayments::Resources::Payouts::Breakup::Details) }
        attr_reader :details

        # Returns the breakdown of a payout by event type (payments, refunds, disputes,
        # fees, etc.) in the payout's currency. Each amount is proportionally allocated
        # based on USD equivalent values, ensuring the total sums exactly to the payout
        # amount. A settlement batch payout shows a row in the payout currency at its
        # native amount, and a row in a different currency at the mid-market rate of the
        # payout's conversion. The `currency_conversion` line holds only the conversion
        # fee. The `carried_over` line holds the opening balance from the switch to
        # settlement batches and the older rows that the last earlier payout already
        # covered. The `unattributed` line shows the payout amount that the rows do not
        # account for.
        sig do
          params(
            payout_id: String,
            request_options: Dodopayments::RequestOptions::OrHash
          ).returns(
            T::Array[Dodopayments::Models::Payouts::BreakupRetrieveResponseItem]
          )
        end
        def retrieve(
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

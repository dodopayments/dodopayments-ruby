# typed: strong

module Dodopayments
  module Models
    module Payouts
      class BreakupRetrieveResponseItem < Dodopayments::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::Models::Payouts::BreakupRetrieveResponseItem,
              Dodopayments::Internal::AnyHash
            )
          end

        # The type of balance ledger event (e.g., "payment", "refund", "dispute",
        # "payment_fees"), or `unattributed` for the payout amount the entries do not
        # account for. A settlement batch payout shows `carried_over` for its opening
        # balance and the older entries up to the last earlier payout.
        sig { returns(String) }
        attr_accessor :event_type

        # Total amount for this event type in the payout's currency, in that currency's
        # smallest unit (cents for USD, yen for JPY, fils for KWD).
        sig { returns(Integer) }
        attr_accessor :total

        # Payout breakup aggregated by event type, with amounts in the payout's currency.
        #
        # The rows sum to the payout amount. The last row can be `unattributed`, which is
        # not a ledger event type. It holds the payout amount less the entries that fund
        # it, and it takes either sign:
        #
        # - Positive: the entries come to less than the payout, so the payout drew on the
        #   balance an earlier cycle left over. A cycle of refunds and disputes produces a
        #   large positive value.
        # - Negative: the entries come to more than the payout, and the remainder funds a
        #   later payout. This is the common case, for two reasons. The walk that claims
        #   the entries stops at the first one that reaches its target, so it passes the
        #   target by part of an entry. The target is also the gross debit, which holds
        #   the payout fee, and the fee is not a line here.
        #
        # The row is absent when the two are equal.
        sig do
          params(event_type: String, total: Integer).returns(T.attached_class)
        end
        def self.new(
          # The type of balance ledger event (e.g., "payment", "refund", "dispute",
          # "payment_fees"), or `unattributed` for the payout amount the entries do not
          # account for. A settlement batch payout shows `carried_over` for its opening
          # balance and the older entries up to the last earlier payout.
          event_type:,
          # Total amount for this event type in the payout's currency, in that currency's
          # smallest unit (cents for USD, yen for JPY, fils for KWD).
          total:
        )
        end

        sig { override.returns({ event_type: String, total: Integer }) }
        def to_hash
        end
      end

      BreakupRetrieveResponse =
        T.let(
          Dodopayments::Internal::Type::ArrayOf[
            Dodopayments::Models::Payouts::BreakupRetrieveResponseItem
          ],
          Dodopayments::Internal::Type::Converter
        )
    end
  end
end

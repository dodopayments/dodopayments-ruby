# typed: strong

module Dodopayments
  module Models
    class UpsellReportEdge < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Dodopayments::UpsellReportEdge, Dodopayments::Internal::AnyHash)
        end

      sig { returns(Integer) }
      attr_accessor :count

      # `start` or an offer ID.
      sig { returns(String) }
      attr_accessor :from

      # An offer ID, `ended`, or `open` for an offer with no result at this time.
      sig { returns(String) }
      attr_accessor :to

      # The result of the offer `from`: `accepted`, `declined`, `timed_out`, `skipped`,
      # `failed` or `open`. `null` when `from` is `start`.
      sig { returns(T.nilable(String)) }
      attr_accessor :outcome

      sig do
        params(
          count: Integer,
          from: String,
          to: String,
          outcome: T.nilable(String)
        ).returns(T.attached_class)
      end
      def self.new(
        count:,
        # `start` or an offer ID.
        from:,
        # An offer ID, `ended`, or `open` for an offer with no result at this time.
        to:,
        # The result of the offer `from`: `accepted`, `declined`, `timed_out`, `skipped`,
        # `failed` or `open`. `null` when `from` is `start`.
        outcome: nil
      )
      end

      sig do
        override.returns(
          {
            count: Integer,
            from: String,
            to: String,
            outcome: T.nilable(String)
          }
        )
      end
      def to_hash
      end
    end
  end
end

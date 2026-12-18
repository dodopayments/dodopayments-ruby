# typed: strong

module Dodopayments
  module Models
    class FuturePayment < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Dodopayments::FuturePayment, Dodopayments::Internal::AnyHash)
        end

      # The amount of each renewal, including tax, in the response currency. A block
      # after a code ends is an estimate: that renewal can round the price again, for
      # example to a charm price.
      sig { returns(Integer) }
      attr_accessor :amount

      # The date of the first renewal of the block.
      sig { returns(Date) }
      attr_accessor :starts_at

      # The tax in `amount`. It is an estimate when `amount` is an estimate.
      sig { returns(Integer) }
      attr_accessor :tax

      # The number of renewals at this amount. `None` has no end.
      sig { returns(T.nilable(Integer)) }
      attr_accessor :cycles

      # One block of renewals at the same amount. A new block starts each time a code
      # ends.
      sig do
        params(
          amount: Integer,
          starts_at: Date,
          tax: Integer,
          cycles: T.nilable(Integer)
        ).returns(T.attached_class)
      end
      def self.new(
        # The amount of each renewal, including tax, in the response currency. A block
        # after a code ends is an estimate: that renewal can round the price again, for
        # example to a charm price.
        amount:,
        # The date of the first renewal of the block.
        starts_at:,
        # The tax in `amount`. It is an estimate when `amount` is an estimate.
        tax:,
        # The number of renewals at this amount. `None` has no end.
        cycles: nil
      )
      end

      sig do
        override.returns(
          {
            amount: Integer,
            starts_at: Date,
            tax: Integer,
            cycles: T.nilable(Integer)
          }
        )
      end
      def to_hash
      end
    end
  end
end

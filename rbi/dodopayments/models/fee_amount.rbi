# typed: strong

module Dodopayments
  module Models
    class FeeAmount < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Dodopayments::FeeAmount, Dodopayments::Internal::AnyHash)
        end

      # The fee in the smallest unit of `currency`, for example cents for USD.
      sig { returns(Integer) }
      attr_accessor :amount

      # The currency of the fee.
      sig { returns(Dodopayments::Currency::TaggedSymbol) }
      attr_accessor :currency

      # A fee that Dodo takes, net of its reversals.
      sig do
        params(
          amount: Integer,
          currency: Dodopayments::Currency::OrSymbol
        ).returns(T.attached_class)
      end
      def self.new(
        # The fee in the smallest unit of `currency`, for example cents for USD.
        amount:,
        # The currency of the fee.
        currency:
      )
      end

      sig do
        override.returns(
          { amount: Integer, currency: Dodopayments::Currency::TaggedSymbol }
        )
      end
      def to_hash
      end
    end
  end
end

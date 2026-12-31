# typed: strong

module Dodopayments
  module Models
    class UpsellReportRevenue < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::UpsellReportRevenue,
            Dodopayments::Internal::AnyHash
          )
        end

      # In the smallest unit of the currency.
      sig { returns(Integer) }
      attr_accessor :amount

      sig { returns(String) }
      attr_accessor :currency

      sig { returns(Integer) }
      attr_accessor :payments

      # The succeeded payments of an offer in one currency. A refund does not decrease
      # the amount.
      sig do
        params(amount: Integer, currency: String, payments: Integer).returns(
          T.attached_class
        )
      end
      def self.new(
        # In the smallest unit of the currency.
        amount:,
        currency:,
        payments:
      )
      end

      sig do
        override.returns(
          { amount: Integer, currency: String, payments: Integer }
        )
      end
      def to_hash
      end
    end
  end
end

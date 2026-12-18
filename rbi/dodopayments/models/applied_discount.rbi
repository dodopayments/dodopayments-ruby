# typed: strong

module Dodopayments
  module Models
    class AppliedDiscount < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Dodopayments::AppliedDiscount, Dodopayments::Internal::AnyHash)
        end

      # The amount of the code: basis points for `percentage`, subunits for `flat`.
      sig { returns(Integer) }
      attr_accessor :amount

      # The deduction of this code on this line, in the response currency. The quote
      # rounds each deduction alone. After a currency conversion or an adaptive fee, the
      # sum can differ from the line discount by the rounding of the unit prices.
      sig { returns(Integer) }
      attr_accessor :amount_saved

      sig { returns(String) }
      attr_accessor :code

      sig { returns(String) }
      attr_accessor :discount_id

      # `percentage` or `flat`.
      sig { returns(Dodopayments::DiscountType::TaggedSymbol) }
      attr_accessor :type

      # The number of cycles of the code. `None` applies to each renewal.
      sig { returns(T.nilable(Integer)) }
      attr_accessor :cycles

      # One code that changed a line, for the quote.
      sig do
        params(
          amount: Integer,
          amount_saved: Integer,
          code: String,
          discount_id: String,
          type: Dodopayments::DiscountType::OrSymbol,
          cycles: T.nilable(Integer)
        ).returns(T.attached_class)
      end
      def self.new(
        # The amount of the code: basis points for `percentage`, subunits for `flat`.
        amount:,
        # The deduction of this code on this line, in the response currency. The quote
        # rounds each deduction alone. After a currency conversion or an adaptive fee, the
        # sum can differ from the line discount by the rounding of the unit prices.
        amount_saved:,
        code:,
        discount_id:,
        # `percentage` or `flat`.
        type:,
        # The number of cycles of the code. `None` applies to each renewal.
        cycles: nil
      )
      end

      sig do
        override.returns(
          {
            amount: Integer,
            amount_saved: Integer,
            code: String,
            discount_id: String,
            type: Dodopayments::DiscountType::TaggedSymbol,
            cycles: T.nilable(Integer)
          }
        )
      end
      def to_hash
      end
    end
  end
end

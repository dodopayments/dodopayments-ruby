# typed: strong

module Dodopayments
  module Models
    class UpsellJourneyStep < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::UpsellJourneyStep,
            Dodopayments::Internal::AnyHash
          )
        end

      sig { returns(Time) }
      attr_accessor :created_at

      # The currency of the first payment.
      sig { returns(Dodopayments::Currency::TaggedSymbol) }
      attr_accessor :currency

      sig { returns(String) }
      attr_accessor :offer_id

      # The state of one offer in a journey.
      sig { returns(Dodopayments::UpsellStepOutcome::TaggedSymbol) }
      attr_accessor :outcome

      # Each payment of the offer, also a failed one. The oldest comes first.
      sig { returns(T::Array[String]) }
      attr_accessor :payment_ids

      # The position of the offer in the journey. The first offer has `1`.
      sig { returns(Integer) }
      attr_accessor :seq

      sig { returns(Time) }
      attr_accessor :updated_at

      # `null` for an offer that the customer did not see.
      sig { returns(T.nilable(Dodopayments::UpsellPayMode::TaggedSymbol)) }
      attr_accessor :pay_mode

      # The price that the customer saw, with tax, in the smallest unit of `currency`.
      sig { returns(T.nilable(Integer)) }
      attr_accessor :quote_total

      sig do
        params(
          created_at: Time,
          currency: Dodopayments::Currency::OrSymbol,
          offer_id: String,
          outcome: Dodopayments::UpsellStepOutcome::OrSymbol,
          payment_ids: T::Array[String],
          seq: Integer,
          updated_at: Time,
          pay_mode: T.nilable(Dodopayments::UpsellPayMode::OrSymbol),
          quote_total: T.nilable(Integer)
        ).returns(T.attached_class)
      end
      def self.new(
        created_at:,
        # The currency of the first payment.
        currency:,
        offer_id:,
        # The state of one offer in a journey.
        outcome:,
        # Each payment of the offer, also a failed one. The oldest comes first.
        payment_ids:,
        # The position of the offer in the journey. The first offer has `1`.
        seq:,
        updated_at:,
        # `null` for an offer that the customer did not see.
        pay_mode: nil,
        # The price that the customer saw, with tax, in the smallest unit of `currency`.
        quote_total: nil
      )
      end

      sig do
        override.returns(
          {
            created_at: Time,
            currency: Dodopayments::Currency::TaggedSymbol,
            offer_id: String,
            outcome: Dodopayments::UpsellStepOutcome::TaggedSymbol,
            payment_ids: T::Array[String],
            seq: Integer,
            updated_at: Time,
            pay_mode: T.nilable(Dodopayments::UpsellPayMode::TaggedSymbol),
            quote_total: T.nilable(Integer)
          }
        )
      end
      def to_hash
      end
    end
  end
end

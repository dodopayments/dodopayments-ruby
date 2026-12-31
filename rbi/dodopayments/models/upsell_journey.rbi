# typed: strong

module Dodopayments
  module Models
    class UpsellJourney < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Dodopayments::UpsellJourney, Dodopayments::Internal::AnyHash)
        end

      sig { returns(String) }
      attr_accessor :id

      sig { returns(Time) }
      attr_accessor :created_at

      sig { returns(String) }
      attr_accessor :customer_id

      # The customer gets no offer after this time.
      sig { returns(Time) }
      attr_accessor :expires_at

      sig { returns(String) }
      attr_accessor :first_payment_id

      sig { returns(String) }
      attr_accessor :funnel_id

      # The state of an upsell journey.
      sig { returns(Dodopayments::UpsellJourneyStatus::TaggedSymbol) }
      attr_accessor :status

      # The offers of the journey, in the order that the customer reached them.
      sig { returns(T::Array[Dodopayments::UpsellJourneyStep]) }
      attr_accessor :steps

      # The version of the funnel that the customer saw.
      sig { returns(Integer) }
      attr_accessor :version_no

      # The journey that one first payment started, for the merchant.
      sig do
        params(
          id: String,
          created_at: Time,
          customer_id: String,
          expires_at: Time,
          first_payment_id: String,
          funnel_id: String,
          status: Dodopayments::UpsellJourneyStatus::OrSymbol,
          steps: T::Array[Dodopayments::UpsellJourneyStep::OrHash],
          version_no: Integer
        ).returns(T.attached_class)
      end
      def self.new(
        id:,
        created_at:,
        customer_id:,
        # The customer gets no offer after this time.
        expires_at:,
        first_payment_id:,
        funnel_id:,
        # The state of an upsell journey.
        status:,
        # The offers of the journey, in the order that the customer reached them.
        steps:,
        # The version of the funnel that the customer saw.
        version_no:
      )
      end

      sig do
        override.returns(
          {
            id: String,
            created_at: Time,
            customer_id: String,
            expires_at: Time,
            first_payment_id: String,
            funnel_id: String,
            status: Dodopayments::UpsellJourneyStatus::TaggedSymbol,
            steps: T::Array[Dodopayments::UpsellJourneyStep],
            version_no: Integer
          }
        )
      end
      def to_hash
      end
    end
  end
end

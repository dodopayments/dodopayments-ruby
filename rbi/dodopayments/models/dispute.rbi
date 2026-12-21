# typed: strong

module Dodopayments
  module Models
    class Dispute < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Dodopayments::Dispute, Dodopayments::Internal::AnyHash)
        end

      # The amount involved in the dispute, represented as a string to accommodate
      # precision.
      sig { returns(String) }
      attr_accessor :amount

      # The unique identifier of the business involved in the dispute.
      sig { returns(String) }
      attr_accessor :business_id

      # The timestamp of when the dispute was created, in UTC.
      sig { returns(Time) }
      attr_accessor :created_at

      # The currency of the disputed amount, represented as an ISO 4217 currency code.
      sig { returns(String) }
      attr_accessor :currency

      # The unique identifier of the dispute.
      sig { returns(String) }
      attr_accessor :dispute_id

      # The current stage of the dispute process.
      sig { returns(Dodopayments::DisputeStage::TaggedSymbol) }
      attr_accessor :dispute_stage

      # The current status of the dispute.
      sig { returns(Dodopayments::DisputeStatus::TaggedSymbol) }
      attr_accessor :dispute_status

      # The unique identifier of the payment associated with the dispute.
      sig { returns(String) }
      attr_accessor :payment_id

      # The time by which the merchant must respond to the dispute, in UTC. An open
      # dispute that has no response by this time is accepted.
      sig { returns(Time) }
      attr_accessor :respond_by

      # Dodo's fee for this dispute, net of reversals. It changes when the dispute is
      # resolved through Visa RDR. Null when no fee applies.
      sig { returns(T.nilable(Dodopayments::FeeAmount)) }
      attr_reader :fee

      sig { params(fee: T.nilable(Dodopayments::FeeAmount::OrHash)).void }
      attr_writer :fee

      # Whether the dispute was resolved by Rapid Dispute Resolution
      sig { returns(T.nilable(T::Boolean)) }
      attr_accessor :is_resolved_by_rdr

      # Remarks
      sig { returns(T.nilable(String)) }
      attr_accessor :remarks

      sig do
        params(
          amount: String,
          business_id: String,
          created_at: Time,
          currency: String,
          dispute_id: String,
          dispute_stage: Dodopayments::DisputeStage::OrSymbol,
          dispute_status: Dodopayments::DisputeStatus::OrSymbol,
          payment_id: String,
          respond_by: Time,
          fee: T.nilable(Dodopayments::FeeAmount::OrHash),
          is_resolved_by_rdr: T.nilable(T::Boolean),
          remarks: T.nilable(String)
        ).returns(T.attached_class)
      end
      def self.new(
        # The amount involved in the dispute, represented as a string to accommodate
        # precision.
        amount:,
        # The unique identifier of the business involved in the dispute.
        business_id:,
        # The timestamp of when the dispute was created, in UTC.
        created_at:,
        # The currency of the disputed amount, represented as an ISO 4217 currency code.
        currency:,
        # The unique identifier of the dispute.
        dispute_id:,
        # The current stage of the dispute process.
        dispute_stage:,
        # The current status of the dispute.
        dispute_status:,
        # The unique identifier of the payment associated with the dispute.
        payment_id:,
        # The time by which the merchant must respond to the dispute, in UTC. An open
        # dispute that has no response by this time is accepted.
        respond_by:,
        # Dodo's fee for this dispute, net of reversals. It changes when the dispute is
        # resolved through Visa RDR. Null when no fee applies.
        fee: nil,
        # Whether the dispute was resolved by Rapid Dispute Resolution
        is_resolved_by_rdr: nil,
        # Remarks
        remarks: nil
      )
      end

      sig do
        override.returns(
          {
            amount: String,
            business_id: String,
            created_at: Time,
            currency: String,
            dispute_id: String,
            dispute_stage: Dodopayments::DisputeStage::TaggedSymbol,
            dispute_status: Dodopayments::DisputeStatus::TaggedSymbol,
            payment_id: String,
            respond_by: Time,
            fee: T.nilable(Dodopayments::FeeAmount),
            is_resolved_by_rdr: T.nilable(T::Boolean),
            remarks: T.nilable(String)
          }
        )
      end
      def to_hash
      end
    end
  end
end

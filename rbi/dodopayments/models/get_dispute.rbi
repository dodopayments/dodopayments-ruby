# typed: strong

module Dodopayments
  module Models
    class GetDispute < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Dodopayments::GetDispute, Dodopayments::Internal::AnyHash)
        end

      # The policy links that the customer accepted, one item for each brand.
      sig { returns(T::Array[Dodopayments::AcceptedPolicy]) }
      attr_accessor :accepted_policies

      # The amount involved in the dispute, represented as a string to accommodate
      # precision.
      sig { returns(String) }
      attr_accessor :amount

      # Brand id this dispute belongs to
      sig { returns(String) }
      attr_accessor :brand_id

      # The unique identifier of the business involved in the dispute.
      sig { returns(String) }
      attr_accessor :business_id

      # The timestamp of when the dispute was created, in UTC.
      sig { returns(Time) }
      attr_accessor :created_at

      # The currency of the disputed amount, represented as an ISO 4217 currency code.
      sig { returns(String) }
      attr_accessor :currency

      # The customer who filed the dispute
      sig { returns(Dodopayments::CustomerLimitedDetails) }
      attr_reader :customer

      sig do
        params(customer: Dodopayments::CustomerLimitedDetails::OrHash).void
      end
      attr_writer :customer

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

      # Which processor handled the underlying payment. `stripe` / `adyen` for BYOP
      # routes (the merchant's own payment connector); `dodo` for everything Dodo
      # processed itself.
      sig { returns(Dodopayments::GetDispute::PaymentProvider::TaggedSymbol) }
      attr_accessor :payment_provider

      # The time by which the merchant must respond to the dispute, in UTC. An open
      # dispute that has no response by this time is accepted.
      sig { returns(Time) }
      attr_accessor :respond_by

      # The last save of the draft evidence of the merchant. Null when the dispute has
      # no draft.
      sig { returns(T.nilable(Time)) }
      attr_accessor :draft_updated_at

      # Dodo's fee for this dispute, net of reversals. It changes when the dispute is
      # resolved through Visa RDR. Null when no fee applies.
      sig { returns(T.nilable(Dodopayments::FeeAmount)) }
      attr_reader :fee

      sig { params(fee: T.nilable(Dodopayments::FeeAmount::OrHash)).void }
      attr_writer :fee

      # Whether the dispute was resolved by Rapid Dispute Resolution
      sig { returns(T.nilable(T::Boolean)) }
      attr_accessor :is_resolved_by_rdr

      # The card network that has the reason code in its code list, for example `visa`
      # or `upi`. If no list has the code, this is the network of the payment.
      sig { returns(T.nilable(String)) }
      attr_accessor :network

      # The reason code that the card network gave to the dispute, for example `10.4`.
      sig { returns(T.nilable(String)) }
      attr_accessor :network_reason_code

      # Reason for the dispute
      sig { returns(T.nilable(String)) }
      attr_accessor :reason

      # A short name for the dispute reason, for example "Fraud: card-absent
      # transaction".
      sig { returns(T.nilable(String)) }
      attr_accessor :reason_title

      # Remarks
      sig { returns(T.nilable(String)) }
      attr_accessor :remarks

      # The time when the customer accepted the policy links of the merchant at
      # checkout. For a payment of a subscription, this is the acceptance of the first
      # payment. Null when the customer accepted no policy links.
      sig { returns(T.nilable(Time)) }
      attr_accessor :terms_accepted_at

      sig do
        params(
          accepted_policies: T::Array[Dodopayments::AcceptedPolicy::OrHash],
          amount: String,
          brand_id: String,
          business_id: String,
          created_at: Time,
          currency: String,
          customer: Dodopayments::CustomerLimitedDetails::OrHash,
          dispute_id: String,
          dispute_stage: Dodopayments::DisputeStage::OrSymbol,
          dispute_status: Dodopayments::DisputeStatus::OrSymbol,
          payment_id: String,
          payment_provider: Dodopayments::GetDispute::PaymentProvider::OrSymbol,
          respond_by: Time,
          draft_updated_at: T.nilable(Time),
          fee: T.nilable(Dodopayments::FeeAmount::OrHash),
          is_resolved_by_rdr: T.nilable(T::Boolean),
          network: T.nilable(String),
          network_reason_code: T.nilable(String),
          reason: T.nilable(String),
          reason_title: T.nilable(String),
          remarks: T.nilable(String),
          terms_accepted_at: T.nilable(Time)
        ).returns(T.attached_class)
      end
      def self.new(
        # The policy links that the customer accepted, one item for each brand.
        accepted_policies:,
        # The amount involved in the dispute, represented as a string to accommodate
        # precision.
        amount:,
        # Brand id this dispute belongs to
        brand_id:,
        # The unique identifier of the business involved in the dispute.
        business_id:,
        # The timestamp of when the dispute was created, in UTC.
        created_at:,
        # The currency of the disputed amount, represented as an ISO 4217 currency code.
        currency:,
        # The customer who filed the dispute
        customer:,
        # The unique identifier of the dispute.
        dispute_id:,
        # The current stage of the dispute process.
        dispute_stage:,
        # The current status of the dispute.
        dispute_status:,
        # The unique identifier of the payment associated with the dispute.
        payment_id:,
        # Which processor handled the underlying payment. `stripe` / `adyen` for BYOP
        # routes (the merchant's own payment connector); `dodo` for everything Dodo
        # processed itself.
        payment_provider:,
        # The time by which the merchant must respond to the dispute, in UTC. An open
        # dispute that has no response by this time is accepted.
        respond_by:,
        # The last save of the draft evidence of the merchant. Null when the dispute has
        # no draft.
        draft_updated_at: nil,
        # Dodo's fee for this dispute, net of reversals. It changes when the dispute is
        # resolved through Visa RDR. Null when no fee applies.
        fee: nil,
        # Whether the dispute was resolved by Rapid Dispute Resolution
        is_resolved_by_rdr: nil,
        # The card network that has the reason code in its code list, for example `visa`
        # or `upi`. If no list has the code, this is the network of the payment.
        network: nil,
        # The reason code that the card network gave to the dispute, for example `10.4`.
        network_reason_code: nil,
        # Reason for the dispute
        reason: nil,
        # A short name for the dispute reason, for example "Fraud: card-absent
        # transaction".
        reason_title: nil,
        # Remarks
        remarks: nil,
        # The time when the customer accepted the policy links of the merchant at
        # checkout. For a payment of a subscription, this is the acceptance of the first
        # payment. Null when the customer accepted no policy links.
        terms_accepted_at: nil
      )
      end

      sig do
        override.returns(
          {
            accepted_policies: T::Array[Dodopayments::AcceptedPolicy],
            amount: String,
            brand_id: String,
            business_id: String,
            created_at: Time,
            currency: String,
            customer: Dodopayments::CustomerLimitedDetails,
            dispute_id: String,
            dispute_stage: Dodopayments::DisputeStage::TaggedSymbol,
            dispute_status: Dodopayments::DisputeStatus::TaggedSymbol,
            payment_id: String,
            payment_provider:
              Dodopayments::GetDispute::PaymentProvider::TaggedSymbol,
            respond_by: Time,
            draft_updated_at: T.nilable(Time),
            fee: T.nilable(Dodopayments::FeeAmount),
            is_resolved_by_rdr: T.nilable(T::Boolean),
            network: T.nilable(String),
            network_reason_code: T.nilable(String),
            reason: T.nilable(String),
            reason_title: T.nilable(String),
            remarks: T.nilable(String),
            terms_accepted_at: T.nilable(Time)
          }
        )
      end
      def to_hash
      end

      # Which processor handled the underlying payment. `stripe` / `adyen` for BYOP
      # routes (the merchant's own payment connector); `dodo` for everything Dodo
      # processed itself.
      module PaymentProvider
        extend Dodopayments::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Dodopayments::GetDispute::PaymentProvider)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        STRIPE =
          T.let(
            :stripe,
            Dodopayments::GetDispute::PaymentProvider::TaggedSymbol
          )
        ADYEN =
          T.let(:adyen, Dodopayments::GetDispute::PaymentProvider::TaggedSymbol)
        DODO =
          T.let(:dodo, Dodopayments::GetDispute::PaymentProvider::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Dodopayments::GetDispute::PaymentProvider::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end

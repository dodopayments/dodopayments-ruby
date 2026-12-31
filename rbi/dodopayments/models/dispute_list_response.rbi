# typed: strong

module Dodopayments
  module Models
    class DisputeListResponse < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::Models::DisputeListResponse,
            Dodopayments::Internal::AnyHash
          )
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

      # Which processor handled the underlying payment. `stripe` / `adyen` for BYOP
      # routes (the merchant's own payment connector); `dodo` for everything Dodo
      # processed itself.
      sig do
        returns(
          Dodopayments::Models::DisputeListResponse::PaymentProvider::TaggedSymbol
        )
      end
      attr_accessor :payment_provider

      # The time by which the merchant must respond to the dispute, in UTC. An open
      # dispute that has no response by this time is accepted.
      sig { returns(Time) }
      attr_accessor :respond_by

      # The email of the customer who filed the dispute. Null when the dispute has no
      # customer.
      sig { returns(T.nilable(String)) }
      attr_accessor :customer_email

      # The last save of the draft evidence of the merchant. Null when the dispute has
      # no draft.
      sig { returns(T.nilable(Time)) }
      attr_accessor :draft_updated_at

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

      # A short name for the dispute reason, for example "Fraud: card-absent
      # transaction".
      sig { returns(T.nilable(String)) }
      attr_accessor :reason_title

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
          payment_provider:
            Dodopayments::Models::DisputeListResponse::PaymentProvider::OrSymbol,
          respond_by: Time,
          customer_email: T.nilable(String),
          draft_updated_at: T.nilable(Time),
          is_resolved_by_rdr: T.nilable(T::Boolean),
          network: T.nilable(String),
          network_reason_code: T.nilable(String),
          reason_title: T.nilable(String)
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
        # Which processor handled the underlying payment. `stripe` / `adyen` for BYOP
        # routes (the merchant's own payment connector); `dodo` for everything Dodo
        # processed itself.
        payment_provider:,
        # The time by which the merchant must respond to the dispute, in UTC. An open
        # dispute that has no response by this time is accepted.
        respond_by:,
        # The email of the customer who filed the dispute. Null when the dispute has no
        # customer.
        customer_email: nil,
        # The last save of the draft evidence of the merchant. Null when the dispute has
        # no draft.
        draft_updated_at: nil,
        # Whether the dispute was resolved by Rapid Dispute Resolution
        is_resolved_by_rdr: nil,
        # The card network that has the reason code in its code list, for example `visa`
        # or `upi`. If no list has the code, this is the network of the payment.
        network: nil,
        # The reason code that the card network gave to the dispute, for example `10.4`.
        network_reason_code: nil,
        # A short name for the dispute reason, for example "Fraud: card-absent
        # transaction".
        reason_title: nil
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
            payment_provider:
              Dodopayments::Models::DisputeListResponse::PaymentProvider::TaggedSymbol,
            respond_by: Time,
            customer_email: T.nilable(String),
            draft_updated_at: T.nilable(Time),
            is_resolved_by_rdr: T.nilable(T::Boolean),
            network: T.nilable(String),
            network_reason_code: T.nilable(String),
            reason_title: T.nilable(String)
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
            T.all(
              Symbol,
              Dodopayments::Models::DisputeListResponse::PaymentProvider
            )
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        STRIPE =
          T.let(
            :stripe,
            Dodopayments::Models::DisputeListResponse::PaymentProvider::TaggedSymbol
          )
        ADYEN =
          T.let(
            :adyen,
            Dodopayments::Models::DisputeListResponse::PaymentProvider::TaggedSymbol
          )
        DODO =
          T.let(
            :dodo,
            Dodopayments::Models::DisputeListResponse::PaymentProvider::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Dodopayments::Models::DisputeListResponse::PaymentProvider::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end
    end
  end
end

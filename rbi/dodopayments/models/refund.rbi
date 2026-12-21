# typed: strong

module Dodopayments
  module Models
    class Refund < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Dodopayments::Refund, Dodopayments::Internal::AnyHash)
        end

      # Brand id this refund belongs to
      sig { returns(String) }
      attr_accessor :brand_id

      # The unique identifier of the business issuing the refund.
      sig { returns(String) }
      attr_accessor :business_id

      # The timestamp of when the refund was created in UTC.
      sig { returns(Time) }
      attr_accessor :created_at

      # Details about the customer for this refund (from the associated payment)
      sig { returns(Dodopayments::CustomerLimitedDetails) }
      attr_reader :customer

      sig do
        params(customer: Dodopayments::CustomerLimitedDetails::OrHash).void
      end
      attr_writer :customer

      # If true the refund is a partial refund
      sig { returns(T::Boolean) }
      attr_accessor :is_partial

      # True when Dodo Payments made this refund automatically because of an Ethoca
      # alert on the payment. An Ethoca alert refund is always a full refund.
      sig { returns(T::Boolean) }
      attr_accessor :is_refunded_by_ethoca

      # Additional metadata stored with the refund.
      sig { returns(T::Hash[Symbol, Dodopayments::MetadataItem::Variants]) }
      attr_accessor :metadata

      # The unique identifier of the payment associated with the refund.
      sig { returns(String) }
      attr_accessor :payment_id

      # The unique identifier of the refund.
      sig { returns(String) }
      attr_accessor :refund_id

      # The current status of the refund.
      sig { returns(Dodopayments::RefundStatus::TaggedSymbol) }
      attr_accessor :status

      # The refunded amount.
      sig { returns(T.nilable(Integer)) }
      attr_accessor :amount

      # The currency of the refund, represented as an ISO 4217 currency code.
      sig { returns(T.nilable(Dodopayments::Currency::TaggedSymbol)) }
      attr_accessor :currency

      # Dodo's fee for this refund, net of reversals. It changes when the refund fails.
      # Null when no fee applies.
      sig { returns(T.nilable(Dodopayments::FeeAmount)) }
      attr_reader :fee

      sig { params(fee: T.nilable(Dodopayments::FeeAmount::OrHash)).void }
      attr_writer :fee

      # The reference number that the card network or the bank gives to the refund. The
      # customer can give this number to their bank to trace the refund. It is null
      # until the reference is available.
      sig { returns(T.nilable(String)) }
      attr_accessor :network_reference

      # The kind of `network_reference`: ARN, STAN or RRN.
      sig do
        returns(
          T.nilable(Dodopayments::RefundNetworkReferenceType::TaggedSymbol)
        )
      end
      attr_accessor :network_reference_type

      # The time in UTC when `network_reference` became available. It is null when the
      # reference is not available, or when it became available before this field
      # existed.
      sig { returns(T.nilable(Time)) }
      attr_accessor :network_reference_updated_at

      # The reason provided for the refund, if any. Optional.
      sig { returns(T.nilable(String)) }
      attr_accessor :reason

      sig do
        params(
          brand_id: String,
          business_id: String,
          created_at: Time,
          customer: Dodopayments::CustomerLimitedDetails::OrHash,
          is_partial: T::Boolean,
          is_refunded_by_ethoca: T::Boolean,
          metadata: T::Hash[Symbol, Dodopayments::MetadataItem::Variants],
          payment_id: String,
          refund_id: String,
          status: Dodopayments::RefundStatus::OrSymbol,
          amount: T.nilable(Integer),
          currency: T.nilable(Dodopayments::Currency::OrSymbol),
          fee: T.nilable(Dodopayments::FeeAmount::OrHash),
          network_reference: T.nilable(String),
          network_reference_type:
            T.nilable(Dodopayments::RefundNetworkReferenceType::OrSymbol),
          network_reference_updated_at: T.nilable(Time),
          reason: T.nilable(String)
        ).returns(T.attached_class)
      end
      def self.new(
        # Brand id this refund belongs to
        brand_id:,
        # The unique identifier of the business issuing the refund.
        business_id:,
        # The timestamp of when the refund was created in UTC.
        created_at:,
        # Details about the customer for this refund (from the associated payment)
        customer:,
        # If true the refund is a partial refund
        is_partial:,
        # True when Dodo Payments made this refund automatically because of an Ethoca
        # alert on the payment. An Ethoca alert refund is always a full refund.
        is_refunded_by_ethoca:,
        # Additional metadata stored with the refund.
        metadata:,
        # The unique identifier of the payment associated with the refund.
        payment_id:,
        # The unique identifier of the refund.
        refund_id:,
        # The current status of the refund.
        status:,
        # The refunded amount.
        amount: nil,
        # The currency of the refund, represented as an ISO 4217 currency code.
        currency: nil,
        # Dodo's fee for this refund, net of reversals. It changes when the refund fails.
        # Null when no fee applies.
        fee: nil,
        # The reference number that the card network or the bank gives to the refund. The
        # customer can give this number to their bank to trace the refund. It is null
        # until the reference is available.
        network_reference: nil,
        # The kind of `network_reference`: ARN, STAN or RRN.
        network_reference_type: nil,
        # The time in UTC when `network_reference` became available. It is null when the
        # reference is not available, or when it became available before this field
        # existed.
        network_reference_updated_at: nil,
        # The reason provided for the refund, if any. Optional.
        reason: nil
      )
      end

      sig do
        override.returns(
          {
            brand_id: String,
            business_id: String,
            created_at: Time,
            customer: Dodopayments::CustomerLimitedDetails,
            is_partial: T::Boolean,
            is_refunded_by_ethoca: T::Boolean,
            metadata: T::Hash[Symbol, Dodopayments::MetadataItem::Variants],
            payment_id: String,
            refund_id: String,
            status: Dodopayments::RefundStatus::TaggedSymbol,
            amount: T.nilable(Integer),
            currency: T.nilable(Dodopayments::Currency::TaggedSymbol),
            fee: T.nilable(Dodopayments::FeeAmount),
            network_reference: T.nilable(String),
            network_reference_type:
              T.nilable(Dodopayments::RefundNetworkReferenceType::TaggedSymbol),
            network_reference_updated_at: T.nilable(Time),
            reason: T.nilable(String)
          }
        )
      end
      def to_hash
      end
    end
  end
end

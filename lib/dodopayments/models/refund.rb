# frozen_string_literal: true

module Dodopayments
  module Models
    # @see Dodopayments::Resources::Refunds#create
    class Refund < Dodopayments::Internal::Type::BaseModel
      # @!attribute brand_id
      #   Brand id this refund belongs to
      #
      #   @return [String]
      required :brand_id, String

      # @!attribute business_id
      #   The unique identifier of the business issuing the refund.
      #
      #   @return [String]
      required :business_id, String

      # @!attribute created_at
      #   The timestamp of when the refund was created in UTC.
      #
      #   @return [Time]
      required :created_at, Time

      # @!attribute customer
      #   Details about the customer for this refund (from the associated payment)
      #
      #   @return [Dodopayments::Models::CustomerLimitedDetails]
      required :customer, -> { Dodopayments::CustomerLimitedDetails }

      # @!attribute is_partial
      #   If true the refund is a partial refund
      #
      #   @return [Boolean]
      required :is_partial, Dodopayments::Internal::Type::Boolean

      # @!attribute is_refunded_by_ethoca
      #   True when Dodo Payments made this refund automatically because of an Ethoca
      #   alert on the payment. An Ethoca alert refund is always a full refund.
      #
      #   @return [Boolean]
      required :is_refunded_by_ethoca, Dodopayments::Internal::Type::Boolean

      # @!attribute metadata
      #   Additional metadata stored with the refund.
      #
      #   @return [Hash{Symbol=>String, Float, Boolean}]
      required :metadata, -> { Dodopayments::Internal::Type::HashOf[union: Dodopayments::MetadataItem] }

      # @!attribute payment_id
      #   The unique identifier of the payment associated with the refund.
      #
      #   @return [String]
      required :payment_id, String

      # @!attribute refund_id
      #   The unique identifier of the refund.
      #
      #   @return [String]
      required :refund_id, String

      # @!attribute status
      #   The current status of the refund.
      #
      #   @return [Symbol, Dodopayments::Models::RefundStatus]
      required :status, enum: -> { Dodopayments::RefundStatus }

      # @!attribute amount
      #   The refunded amount.
      #
      #   @return [Integer, nil]
      optional :amount, Integer, nil?: true

      # @!attribute currency
      #   The currency of the refund, represented as an ISO 4217 currency code.
      #
      #   @return [Symbol, Dodopayments::Models::Currency, nil]
      optional :currency, enum: -> { Dodopayments::Currency }, nil?: true

      # @!attribute fee
      #   Dodo's fee for this refund, net of reversals. It changes when the refund fails.
      #   Null when no fee applies.
      #
      #   @return [Dodopayments::Models::FeeAmount, nil]
      optional :fee, -> { Dodopayments::FeeAmount }, nil?: true

      # @!attribute network_reference
      #   The reference number that the card network or the bank gives to the refund. The
      #   customer can give this number to their bank to trace the refund. It is null
      #   until the reference is available.
      #
      #   @return [String, nil]
      optional :network_reference, String, nil?: true

      # @!attribute network_reference_type
      #   The kind of `network_reference`: ARN, STAN or RRN.
      #
      #   @return [Symbol, Dodopayments::Models::RefundNetworkReferenceType, nil]
      optional :network_reference_type, enum: -> { Dodopayments::RefundNetworkReferenceType }, nil?: true

      # @!attribute network_reference_updated_at
      #   The time in UTC when `network_reference` became available. It is null when the
      #   reference is not available, or when it became available before this field
      #   existed.
      #
      #   @return [Time, nil]
      optional :network_reference_updated_at, Time, nil?: true

      # @!attribute reason
      #   The reason provided for the refund, if any. Optional.
      #
      #   @return [String, nil]
      optional :reason, String, nil?: true

      # @!method initialize(brand_id:, business_id:, created_at:, customer:, is_partial:, is_refunded_by_ethoca:, metadata:, payment_id:, refund_id:, status:, amount: nil, currency: nil, fee: nil, network_reference: nil, network_reference_type: nil, network_reference_updated_at: nil, reason: nil)
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::Refund} for more details.
      #
      #   @param brand_id [String] Brand id this refund belongs to
      #
      #   @param business_id [String] The unique identifier of the business issuing the refund.
      #
      #   @param created_at [Time] The timestamp of when the refund was created in UTC.
      #
      #   @param customer [Dodopayments::Models::CustomerLimitedDetails] Details about the customer for this refund (from the associated payment)
      #
      #   @param is_partial [Boolean] If true the refund is a partial refund
      #
      #   @param is_refunded_by_ethoca [Boolean] True when Dodo Payments made this refund automatically because of an Ethoca aler
      #
      #   @param metadata [Hash{Symbol=>String, Float, Boolean}] Additional metadata stored with the refund.
      #
      #   @param payment_id [String] The unique identifier of the payment associated with the refund.
      #
      #   @param refund_id [String] The unique identifier of the refund.
      #
      #   @param status [Symbol, Dodopayments::Models::RefundStatus] The current status of the refund.
      #
      #   @param amount [Integer, nil] The refunded amount.
      #
      #   @param currency [Symbol, Dodopayments::Models::Currency, nil] The currency of the refund, represented as an ISO 4217 currency code.
      #
      #   @param fee [Dodopayments::Models::FeeAmount, nil] Dodo's fee for this refund, net of reversals. It changes when the refund fails.
      #
      #   @param network_reference [String, nil] The reference number that the card network or the bank gives to the refund. The
      #
      #   @param network_reference_type [Symbol, Dodopayments::Models::RefundNetworkReferenceType, nil] The kind of `network_reference`: ARN, STAN or RRN.
      #
      #   @param network_reference_updated_at [Time, nil] The time in UTC when `network_reference` became available. It is null when the
      #
      #   @param reason [String, nil] The reason provided for the refund, if any. Optional.
    end
  end
end

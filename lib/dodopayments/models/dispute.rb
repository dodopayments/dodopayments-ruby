# frozen_string_literal: true

module Dodopayments
  module Models
    class Dispute < Dodopayments::Internal::Type::BaseModel
      # @!attribute amount
      #   The amount involved in the dispute, represented as a string to accommodate
      #   precision.
      #
      #   @return [String]
      required :amount, String

      # @!attribute business_id
      #   The unique identifier of the business involved in the dispute.
      #
      #   @return [String]
      required :business_id, String

      # @!attribute created_at
      #   The timestamp of when the dispute was created, in UTC.
      #
      #   @return [Time]
      required :created_at, Time

      # @!attribute currency
      #   The currency of the disputed amount, represented as an ISO 4217 currency code.
      #
      #   @return [String]
      required :currency, String

      # @!attribute dispute_id
      #   The unique identifier of the dispute.
      #
      #   @return [String]
      required :dispute_id, String

      # @!attribute dispute_stage
      #   The current stage of the dispute process.
      #
      #   @return [Symbol, Dodopayments::Models::DisputeStage]
      required :dispute_stage, enum: -> { Dodopayments::DisputeStage }

      # @!attribute dispute_status
      #   The current status of the dispute.
      #
      #   @return [Symbol, Dodopayments::Models::DisputeStatus]
      required :dispute_status, enum: -> { Dodopayments::DisputeStatus }

      # @!attribute payment_id
      #   The unique identifier of the payment associated with the dispute.
      #
      #   @return [String]
      required :payment_id, String

      # @!attribute respond_by
      #   The time by which the merchant must respond to the dispute, in UTC. An open
      #   dispute that has no response by this time is accepted.
      #
      #   @return [Time]
      required :respond_by, Time

      # @!attribute fee
      #   Dodo's fee for this dispute, net of reversals. It changes when the dispute is
      #   resolved through Visa RDR. Null when no fee applies.
      #
      #   @return [Dodopayments::Models::FeeAmount, nil]
      optional :fee, -> { Dodopayments::FeeAmount }, nil?: true

      # @!attribute is_resolved_by_rdr
      #   Whether the dispute was resolved by Rapid Dispute Resolution
      #
      #   @return [Boolean, nil]
      optional :is_resolved_by_rdr, Dodopayments::Internal::Type::Boolean, nil?: true

      # @!attribute remarks
      #   Remarks
      #
      #   @return [String, nil]
      optional :remarks, String, nil?: true

      # @!method initialize(amount:, business_id:, created_at:, currency:, dispute_id:, dispute_stage:, dispute_status:, payment_id:, respond_by:, fee: nil, is_resolved_by_rdr: nil, remarks: nil)
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::Dispute} for more details.
      #
      #   @param amount [String] The amount involved in the dispute, represented as a string to accommodate preci
      #
      #   @param business_id [String] The unique identifier of the business involved in the dispute.
      #
      #   @param created_at [Time] The timestamp of when the dispute was created, in UTC.
      #
      #   @param currency [String] The currency of the disputed amount, represented as an ISO 4217 currency code.
      #
      #   @param dispute_id [String] The unique identifier of the dispute.
      #
      #   @param dispute_stage [Symbol, Dodopayments::Models::DisputeStage] The current stage of the dispute process.
      #
      #   @param dispute_status [Symbol, Dodopayments::Models::DisputeStatus] The current status of the dispute.
      #
      #   @param payment_id [String] The unique identifier of the payment associated with the dispute.
      #
      #   @param respond_by [Time] The time by which the merchant must respond to the dispute, in UTC. An open disp
      #
      #   @param fee [Dodopayments::Models::FeeAmount, nil] Dodo's fee for this dispute, net of reversals. It changes when the dispute is re
      #
      #   @param is_resolved_by_rdr [Boolean, nil] Whether the dispute was resolved by Rapid Dispute Resolution
      #
      #   @param remarks [String, nil] Remarks
    end
  end
end

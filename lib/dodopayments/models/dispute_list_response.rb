# frozen_string_literal: true

module Dodopayments
  module Models
    # @see Dodopayments::Resources::Disputes#list
    class DisputeListResponse < Dodopayments::Internal::Type::BaseModel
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

      # @!attribute payment_provider
      #   Which processor handled the underlying payment. `stripe` / `adyen` for BYOP
      #   routes (the merchant's own payment connector); `dodo` for everything Dodo
      #   processed itself.
      #
      #   @return [Symbol, Dodopayments::Models::DisputeListResponse::PaymentProvider]
      required :payment_provider, enum: -> { Dodopayments::Models::DisputeListResponse::PaymentProvider }

      # @!attribute respond_by
      #   The time by which the merchant must respond to the dispute, in UTC. An open
      #   dispute that has no response by this time is accepted.
      #
      #   @return [Time]
      required :respond_by, Time

      # @!attribute customer_email
      #   The email of the customer who filed the dispute. Null when the dispute has no
      #   customer.
      #
      #   @return [String, nil]
      optional :customer_email, String, nil?: true

      # @!attribute draft_updated_at
      #   The last save of the draft evidence of the merchant. Null when the dispute has
      #   no draft.
      #
      #   @return [Time, nil]
      optional :draft_updated_at, Time, nil?: true

      # @!attribute is_resolved_by_rdr
      #   Whether the dispute was resolved by Rapid Dispute Resolution
      #
      #   @return [Boolean, nil]
      optional :is_resolved_by_rdr, Dodopayments::Internal::Type::Boolean, nil?: true

      # @!attribute network
      #   The card network that has the reason code in its code list, for example `visa`
      #   or `upi`. If no list has the code, this is the network of the payment.
      #
      #   @return [String, nil]
      optional :network, String, nil?: true

      # @!attribute network_reason_code
      #   The reason code that the card network gave to the dispute, for example `10.4`.
      #
      #   @return [String, nil]
      optional :network_reason_code, String, nil?: true

      # @!attribute reason_title
      #   A short name for the dispute reason, for example "Fraud: card-absent
      #   transaction".
      #
      #   @return [String, nil]
      optional :reason_title, String, nil?: true

      # @!method initialize(amount:, business_id:, created_at:, currency:, dispute_id:, dispute_stage:, dispute_status:, payment_id:, payment_provider:, respond_by:, customer_email: nil, draft_updated_at: nil, is_resolved_by_rdr: nil, network: nil, network_reason_code: nil, reason_title: nil)
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::DisputeListResponse} for more details.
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
      #   @param payment_provider [Symbol, Dodopayments::Models::DisputeListResponse::PaymentProvider] Which processor handled the underlying payment. `stripe` / `adyen` for
      #
      #   @param respond_by [Time] The time by which the merchant must respond to the dispute, in UTC. An open disp
      #
      #   @param customer_email [String, nil] The email of the customer who filed the dispute. Null when the dispute has no cu
      #
      #   @param draft_updated_at [Time, nil] The last save of the draft evidence of the merchant. Null when the dispute has n
      #
      #   @param is_resolved_by_rdr [Boolean, nil] Whether the dispute was resolved by Rapid Dispute Resolution
      #
      #   @param network [String, nil] The card network that has the reason code in its code list, for example `visa` o
      #
      #   @param network_reason_code [String, nil] The reason code that the card network gave to the dispute, for example `10.4`.
      #
      #   @param reason_title [String, nil] A short name for the dispute reason, for example "Fraud: card-absent transaction

      # Which processor handled the underlying payment. `stripe` / `adyen` for BYOP
      # routes (the merchant's own payment connector); `dodo` for everything Dodo
      # processed itself.
      #
      # @see Dodopayments::Models::DisputeListResponse#payment_provider
      module PaymentProvider
        extend Dodopayments::Internal::Type::Enum

        STRIPE = :stripe
        ADYEN = :adyen
        DODO = :dodo

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end

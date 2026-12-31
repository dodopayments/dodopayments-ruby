# frozen_string_literal: true

module Dodopayments
  module Models
    # @see Dodopayments::Resources::UpsellJourneys#retrieve
    class UpsellJourney < Dodopayments::Internal::Type::BaseModel
      # @!attribute id
      #
      #   @return [String]
      required :id, String

      # @!attribute created_at
      #
      #   @return [Time]
      required :created_at, Time

      # @!attribute customer_id
      #
      #   @return [String]
      required :customer_id, String

      # @!attribute expires_at
      #   The customer gets no offer after this time.
      #
      #   @return [Time]
      required :expires_at, Time

      # @!attribute first_payment_id
      #
      #   @return [String]
      required :first_payment_id, String

      # @!attribute funnel_id
      #
      #   @return [String]
      required :funnel_id, String

      # @!attribute status
      #   The state of an upsell journey.
      #
      #   @return [Symbol, Dodopayments::Models::UpsellJourneyStatus]
      required :status, enum: -> { Dodopayments::UpsellJourneyStatus }

      # @!attribute steps
      #   The offers of the journey, in the order that the customer reached them.
      #
      #   @return [Array<Dodopayments::Models::UpsellJourneyStep>]
      required :steps, -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::UpsellJourneyStep] }

      # @!attribute version_no
      #   The version of the funnel that the customer saw.
      #
      #   @return [Integer]
      required :version_no, Integer

      # @!method initialize(id:, created_at:, customer_id:, expires_at:, first_payment_id:, funnel_id:, status:, steps:, version_no:)
      #   The journey that one first payment started, for the merchant.
      #
      #   @param id [String]
      #
      #   @param created_at [Time]
      #
      #   @param customer_id [String]
      #
      #   @param expires_at [Time] The customer gets no offer after this time.
      #
      #   @param first_payment_id [String]
      #
      #   @param funnel_id [String]
      #
      #   @param status [Symbol, Dodopayments::Models::UpsellJourneyStatus] The state of an upsell journey.
      #
      #   @param steps [Array<Dodopayments::Models::UpsellJourneyStep>] The offers of the journey, in the order that the customer reached them.
      #
      #   @param version_no [Integer] The version of the funnel that the customer saw.
    end
  end
end

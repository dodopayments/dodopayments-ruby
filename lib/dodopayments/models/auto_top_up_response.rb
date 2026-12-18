# frozen_string_literal: true

module Dodopayments
  module Models
    class AutoTopUpResponse < Dodopayments::Internal::Type::BaseModel
      # @!attribute enabled
      #   Whether a debit below the threshold starts a refill.
      #
      #   @return [Boolean]
      required :enabled, Dodopayments::Internal::Type::Boolean

      # @!attribute credits
      #   The credits of one refill. Null uses the credits of one billing period.
      #
      #   @return [String, nil]
      optional :credits, String, nil?: true

      # @!attribute max_refills_per_period
      #   The maximum number of refills in one billing period of the subscription.
      #
      #   @return [Integer, nil]
      optional :max_refills_per_period, Integer, nil?: true

      # @!attribute threshold
      #   A refill starts when a debit takes the balance below this value.
      #
      #   @return [String, nil]
      optional :threshold, String, nil?: true

      # @!method initialize(enabled:, credits: nil, max_refills_per_period: nil, threshold: nil)
      #   The auto top-up settings of one credit entitlement in a response.
      #
      #   @param enabled [Boolean] Whether a debit below the threshold starts a refill.
      #
      #   @param credits [String, nil] The credits of one refill. Null uses the credits of one billing period.
      #
      #   @param max_refills_per_period [Integer, nil] The maximum number of refills in one billing period of the subscription.
      #
      #   @param threshold [String, nil] A refill starts when a debit takes the balance below this value.
    end
  end
end

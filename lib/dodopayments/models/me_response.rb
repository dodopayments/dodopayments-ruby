# frozen_string_literal: true

module Dodopayments
  module Models
    # @see Dodopayments::Resources::Me#retrieve
    class MeResponse < Dodopayments::Internal::Type::BaseModel
      # @!attribute business_id
      #
      #   @return [String]
      required :business_id, String

      # @!attribute credential
      #
      #   @return [Dodopayments::Models::MeCredential]
      required :credential, -> { Dodopayments::MeCredential }

      # @!attribute live_mode
      #   True when the request is in live mode.
      #
      #   @return [Boolean]
      required :live_mode, Dodopayments::Internal::Type::Boolean

      # @!attribute business_name
      #
      #   @return [String, nil]
      optional :business_name, String, nil?: true

      # @!method initialize(business_id:, credential:, live_mode:, business_name: nil)
      #   @param business_id [String]
      #
      #   @param credential [Dodopayments::Models::MeCredential]
      #
      #   @param live_mode [Boolean] True when the request is in live mode.
      #
      #   @param business_name [String, nil]
    end
  end
end

# frozen_string_literal: true

module Dodopayments
  module Models
    class CustomerUpdatedWebhookEvent < Dodopayments::Internal::Type::BaseModel
      # @!attribute business_id
      #   The business identifier
      #
      #   @return [String]
      required :business_id, String

      # @!attribute data
      #
      #   @return [Dodopayments::Models::Customer]
      required :data, -> { Dodopayments::Customer }

      # @!attribute timestamp
      #   The timestamp of when the event occurred
      #
      #   @return [Time]
      required :timestamp, Time

      # @!attribute type
      #   The event type
      #
      #   @return [Symbol, :"customer.updated"]
      required :type, const: :"customer.updated"

      # @!method initialize(business_id:, data:, timestamp:, type: :"customer.updated")
      #   @param business_id [String] The business identifier
      #
      #   @param data [Dodopayments::Models::Customer]
      #
      #   @param timestamp [Time] The timestamp of when the event occurred
      #
      #   @param type [Symbol, :"customer.updated"] The event type
    end
  end
end

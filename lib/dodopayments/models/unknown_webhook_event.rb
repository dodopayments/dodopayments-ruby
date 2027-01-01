# frozen_string_literal: true

module Dodopayments
  module Models
    # A webhook event of a type that this version of the library does not know. Read the
    # other fields of the payload with `event[:data]`.
    class UnknownWebhookEvent < Dodopayments::Internal::Type::BaseModel
      # @!attribute type
      #   The event type
      #
      #   @return [String, nil]
      optional :type, String, nil?: true

      # @!attribute business_id
      #   The business identifier
      #
      #   @return [String, nil]
      optional :business_id, String, nil?: true

      # @!attribute timestamp
      #   The timestamp of when the event occurred
      #
      #   @return [Time, nil]
      optional :timestamp, Time, nil?: true

      # @!method initialize(type: nil, business_id: nil, timestamp: nil)
      #   @param type [String, nil] The event type
      #
      #   @param business_id [String, nil] The business identifier
      #
      #   @param timestamp [Time, nil] The timestamp of when the event occurred
    end
  end
end

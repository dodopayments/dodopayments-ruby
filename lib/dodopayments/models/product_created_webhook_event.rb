# frozen_string_literal: true

module Dodopayments
  module Models
    class ProductCreatedWebhookEvent < Dodopayments::Internal::Type::BaseModel
      # @!attribute business_id
      #   The business identifier
      #
      #   @return [String]
      required :business_id, String

      # @!attribute data
      #   A product, with `is_archived`. An archived product still loads.
      #
      #   @return [Dodopayments::Models::ProductCreatedWebhookEvent::Data]
      required :data, -> { Dodopayments::ProductCreatedWebhookEvent::Data }

      # @!attribute timestamp
      #   The timestamp of when the event occurred
      #
      #   @return [Time]
      required :timestamp, Time

      # @!attribute type
      #   The event type
      #
      #   @return [Symbol, :"product.created"]
      required :type, const: :"product.created"

      # @!method initialize(business_id:, data:, timestamp:, type: :"product.created")
      #   @param business_id [String] The business identifier
      #
      #   @param data [Dodopayments::Models::ProductCreatedWebhookEvent::Data] A product, with `is_archived`. An archived product still loads.
      #
      #   @param timestamp [Time] The timestamp of when the event occurred
      #
      #   @param type [Symbol, :"product.created"] The event type

      # @see Dodopayments::Models::ProductCreatedWebhookEvent#data
      class Data < Dodopayments::Models::Product
        # @!attribute is_archived
        #   `true` when the merchant archived the product.
        #
        #   @return [Boolean]
        required :is_archived, Dodopayments::Internal::Type::Boolean

        # @!method initialize(is_archived:)
        #   A product, with `is_archived`. An archived product still loads.
        #
        #   @param is_archived [Boolean] `true` when the merchant archived the product.
      end
    end
  end
end

# typed: strong

module Dodopayments
  module Models
    # A webhook event of a type that this version of the library does not know. Read the
    # other fields of the payload with `event[:data]`.
    class UnknownWebhookEvent < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::Models::UnknownWebhookEvent,
            Dodopayments::Internal::AnyHash
          )
        end

      # The event type
      sig { returns(T.nilable(String)) }
      attr_accessor :type

      # The business identifier
      sig { returns(T.nilable(String)) }
      attr_accessor :business_id

      # The timestamp of when the event occurred
      sig { returns(T.nilable(Time)) }
      attr_accessor :timestamp

      sig do
        params(
          type: T.nilable(String),
          business_id: T.nilable(String),
          timestamp: T.nilable(Time)
        ).returns(T.attached_class)
      end
      def self.new(
        # The event type
        type: nil,
        # The business identifier
        business_id: nil,
        # The timestamp of when the event occurred
        timestamp: nil
      )
      end

      sig do
        override.returns(
          {
            type: T.nilable(String),
            business_id: T.nilable(String),
            timestamp: T.nilable(Time)
          }
        )
      end
      def to_hash
      end
    end
  end
end

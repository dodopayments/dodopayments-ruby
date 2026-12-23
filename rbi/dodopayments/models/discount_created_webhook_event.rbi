# typed: strong

module Dodopayments
  module Models
    class DiscountCreatedWebhookEvent < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::DiscountCreatedWebhookEvent,
            Dodopayments::Internal::AnyHash
          )
        end

      # The business identifier
      sig { returns(String) }
      attr_accessor :business_id

      # A discount, with `deleted_at`. A deleted discount still loads.
      sig { returns(Dodopayments::DiscountCreatedWebhookEvent::Data) }
      attr_reader :data

      sig do
        params(
          data: Dodopayments::DiscountCreatedWebhookEvent::Data::OrHash
        ).void
      end
      attr_writer :data

      # The timestamp of when the event occurred
      sig { returns(Time) }
      attr_accessor :timestamp

      # The event type
      sig { returns(Symbol) }
      attr_accessor :type

      sig do
        params(
          business_id: String,
          data: Dodopayments::DiscountCreatedWebhookEvent::Data::OrHash,
          timestamp: Time,
          type: Symbol
        ).returns(T.attached_class)
      end
      def self.new(
        # The business identifier
        business_id:,
        # A discount, with `deleted_at`. A deleted discount still loads.
        data:,
        # The timestamp of when the event occurred
        timestamp:,
        # The event type
        type: :"discount.created"
      )
      end

      sig do
        override.returns(
          {
            business_id: String,
            data: Dodopayments::DiscountCreatedWebhookEvent::Data,
            timestamp: Time,
            type: Symbol
          }
        )
      end
      def to_hash
      end

      class Data < Dodopayments::Models::Discount
        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::DiscountCreatedWebhookEvent::Data,
              Dodopayments::Internal::AnyHash
            )
          end

        # The time when the merchant deleted the discount. Null for a live discount.
        sig { returns(T.nilable(Time)) }
        attr_accessor :deleted_at

        # A discount, with `deleted_at`. A deleted discount still loads.
        sig { params(deleted_at: T.nilable(Time)).returns(T.attached_class) }
        def self.new(
          # The time when the merchant deleted the discount. Null for a live discount.
          deleted_at: nil
        )
        end

        sig { override.returns({ deleted_at: T.nilable(Time) }) }
        def to_hash
        end
      end
    end
  end
end

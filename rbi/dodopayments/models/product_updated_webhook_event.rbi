# typed: strong

module Dodopayments
  module Models
    class ProductUpdatedWebhookEvent < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::ProductUpdatedWebhookEvent,
            Dodopayments::Internal::AnyHash
          )
        end

      # The business identifier
      sig { returns(String) }
      attr_accessor :business_id

      # A product, with `is_archived`. An archived product still loads.
      sig { returns(Dodopayments::ProductUpdatedWebhookEvent::Data) }
      attr_reader :data

      sig do
        params(
          data: Dodopayments::ProductUpdatedWebhookEvent::Data::OrHash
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
          data: Dodopayments::ProductUpdatedWebhookEvent::Data::OrHash,
          timestamp: Time,
          type: Symbol
        ).returns(T.attached_class)
      end
      def self.new(
        # The business identifier
        business_id:,
        # A product, with `is_archived`. An archived product still loads.
        data:,
        # The timestamp of when the event occurred
        timestamp:,
        # The event type
        type: :"product.updated"
      )
      end

      sig do
        override.returns(
          {
            business_id: String,
            data: Dodopayments::ProductUpdatedWebhookEvent::Data,
            timestamp: Time,
            type: Symbol
          }
        )
      end
      def to_hash
      end

      class Data < Dodopayments::Models::Product
        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::ProductUpdatedWebhookEvent::Data,
              Dodopayments::Internal::AnyHash
            )
          end

        # `true` when the merchant archived the product.
        sig { returns(T::Boolean) }
        attr_accessor :is_archived

        # A product, with `is_archived`. An archived product still loads.
        sig { params(is_archived: T::Boolean).returns(T.attached_class) }
        def self.new(
          # `true` when the merchant archived the product.
          is_archived:
        )
        end

        sig { override.returns({ is_archived: T::Boolean }) }
        def to_hash
        end
      end
    end
  end
end

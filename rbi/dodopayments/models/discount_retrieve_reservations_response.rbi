# typed: strong

module Dodopayments
  module Models
    class DiscountRetrieveReservationsResponse < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::Models::DiscountRetrieveReservationsResponse,
            Dodopayments::Internal::AnyHash
          )
        end

      # Unpaid payments that hold one use of the code each.
      sig do
        returns(
          T::Array[
            Dodopayments::Models::DiscountRetrieveReservationsResponse::Item
          ]
        )
      end
      attr_accessor :items

      # The open holds of a discount code, newest first, a maximum of 100.
      sig do
        params(
          items:
            T::Array[
              Dodopayments::Models::DiscountRetrieveReservationsResponse::Item::OrHash
            ]
        ).returns(T.attached_class)
      end
      def self.new(
        # Unpaid payments that hold one use of the code each.
        items:
      )
      end

      sig do
        override.returns(
          {
            items:
              T::Array[
                Dodopayments::Models::DiscountRetrieveReservationsResponse::Item
              ]
          }
        )
      end
      def to_hash
      end

      class Item < Dodopayments::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::Models::DiscountRetrieveReservationsResponse::Item,
              Dodopayments::Internal::AnyHash
            )
          end

        sig { returns(Time) }
        attr_accessor :created_at

        sig { returns(String) }
        attr_accessor :customer_id

        # The hold ends at this time if the payment is still open.
        sig { returns(Time) }
        attr_accessor :expires_at

        # The payment that holds the use. Cancel it to free the use.
        sig { returns(String) }
        attr_accessor :payment_id

        # The status of the payment. `null` before the provider call.
        sig { returns(T.nilable(Dodopayments::IntentStatus::TaggedSymbol)) }
        attr_accessor :payment_status

        # The subscription that has this payment as its first payment. Cancel the
        # subscription to free the use.
        sig { returns(T.nilable(String)) }
        attr_accessor :subscription_id

        # One open reservation and the first subscription of its payment, if any.
        sig do
          params(
            created_at: Time,
            customer_id: String,
            expires_at: Time,
            payment_id: String,
            payment_status: T.nilable(Dodopayments::IntentStatus::OrSymbol),
            subscription_id: T.nilable(String)
          ).returns(T.attached_class)
        end
        def self.new(
          created_at:,
          customer_id:,
          # The hold ends at this time if the payment is still open.
          expires_at:,
          # The payment that holds the use. Cancel it to free the use.
          payment_id:,
          # The status of the payment. `null` before the provider call.
          payment_status: nil,
          # The subscription that has this payment as its first payment. Cancel the
          # subscription to free the use.
          subscription_id: nil
        )
        end

        sig do
          override.returns(
            {
              created_at: Time,
              customer_id: String,
              expires_at: Time,
              payment_id: String,
              payment_status:
                T.nilable(Dodopayments::IntentStatus::TaggedSymbol),
              subscription_id: T.nilable(String)
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end

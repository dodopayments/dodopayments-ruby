# typed: strong

module Dodopayments
  module Models
    class AutoTopUpResponse < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::AutoTopUpResponse,
            Dodopayments::Internal::AnyHash
          )
        end

      # Whether a debit below the threshold starts a refill.
      sig { returns(T::Boolean) }
      attr_accessor :enabled

      # The credits of one refill. Null uses the credits of one billing period.
      sig { returns(T.nilable(String)) }
      attr_accessor :credits

      # The maximum number of refills in one billing period of the subscription.
      sig { returns(T.nilable(Integer)) }
      attr_accessor :max_refills_per_period

      # A refill starts when a debit takes the balance below this value.
      sig { returns(T.nilable(String)) }
      attr_accessor :threshold

      # The auto top-up settings of one credit entitlement in a response.
      sig do
        params(
          enabled: T::Boolean,
          credits: T.nilable(String),
          max_refills_per_period: T.nilable(Integer),
          threshold: T.nilable(String)
        ).returns(T.attached_class)
      end
      def self.new(
        # Whether a debit below the threshold starts a refill.
        enabled:,
        # The credits of one refill. Null uses the credits of one billing period.
        credits: nil,
        # The maximum number of refills in one billing period of the subscription.
        max_refills_per_period: nil,
        # A refill starts when a debit takes the balance below this value.
        threshold: nil
      )
      end

      sig do
        override.returns(
          {
            enabled: T::Boolean,
            credits: T.nilable(String),
            max_refills_per_period: T.nilable(Integer),
            threshold: T.nilable(String)
          }
        )
      end
      def to_hash
      end
    end
  end
end

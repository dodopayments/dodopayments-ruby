# typed: strong

module Dodopayments
  module Models
    class UpsellFunnelVersion < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::UpsellFunnelVersion,
            Dodopayments::Internal::AnyHash
          )
        end

      sig { returns(String) }
      attr_accessor :id

      sig { returns(T::Array[Dodopayments::UpsellOffer]) }
      attr_accessor :offers

      sig { returns(T::Array[Dodopayments::UpsellFunnelTrigger]) }
      attr_accessor :triggers

      sig { returns(Integer) }
      attr_accessor :version_no

      # The ID of the first offer.
      sig { returns(T.nilable(String)) }
      attr_accessor :first_offer

      # `null` for a draft.
      sig { returns(T.nilable(Time)) }
      attr_accessor :published_at

      sig do
        params(
          id: String,
          offers: T::Array[Dodopayments::UpsellOffer::OrHash],
          triggers: T::Array[Dodopayments::UpsellFunnelTrigger::OrHash],
          version_no: Integer,
          first_offer: T.nilable(String),
          published_at: T.nilable(Time)
        ).returns(T.attached_class)
      end
      def self.new(
        id:,
        offers:,
        triggers:,
        version_no:,
        # The ID of the first offer.
        first_offer: nil,
        # `null` for a draft.
        published_at: nil
      )
      end

      sig do
        override.returns(
          {
            id: String,
            offers: T::Array[Dodopayments::UpsellOffer],
            triggers: T::Array[Dodopayments::UpsellFunnelTrigger],
            version_no: Integer,
            first_offer: T.nilable(String),
            published_at: T.nilable(Time)
          }
        )
      end
      def to_hash
      end
    end
  end
end

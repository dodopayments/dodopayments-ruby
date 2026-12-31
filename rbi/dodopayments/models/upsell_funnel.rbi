# typed: strong

module Dodopayments
  module Models
    class UpsellFunnel < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Dodopayments::UpsellFunnel, Dodopayments::Internal::AnyHash)
        end

      sig { returns(String) }
      attr_accessor :id

      sig { returns(Time) }
      attr_accessor :created_at

      sig { returns(String) }
      attr_accessor :name

      # The status of an upsell funnel. Only a live funnel shows offers.
      sig { returns(Dodopayments::UpsellFunnelStatus::TaggedSymbol) }
      attr_accessor :status

      sig { returns(Time) }
      attr_accessor :updated_at

      # The changes that are not published. `null` when a live funnel has no changes.
      sig { returns(T.nilable(Dodopayments::UpsellFunnelVersion)) }
      attr_reader :draft

      sig do
        params(draft: T.nilable(Dodopayments::UpsellFunnelVersion::OrHash)).void
      end
      attr_writer :draft

      # The version that customers see. `null` when the funnel is not live.
      sig { returns(T.nilable(Dodopayments::UpsellFunnelVersion)) }
      attr_reader :live_version

      sig do
        params(
          live_version: T.nilable(Dodopayments::UpsellFunnelVersion::OrHash)
        ).void
      end
      attr_writer :live_version

      # An upsell funnel with its live version and its draft.
      sig do
        params(
          id: String,
          created_at: Time,
          name: String,
          status: Dodopayments::UpsellFunnelStatus::OrSymbol,
          updated_at: Time,
          draft: T.nilable(Dodopayments::UpsellFunnelVersion::OrHash),
          live_version: T.nilable(Dodopayments::UpsellFunnelVersion::OrHash)
        ).returns(T.attached_class)
      end
      def self.new(
        id:,
        created_at:,
        name:,
        # The status of an upsell funnel. Only a live funnel shows offers.
        status:,
        updated_at:,
        # The changes that are not published. `null` when a live funnel has no changes.
        draft: nil,
        # The version that customers see. `null` when the funnel is not live.
        live_version: nil
      )
      end

      sig do
        override.returns(
          {
            id: String,
            created_at: Time,
            name: String,
            status: Dodopayments::UpsellFunnelStatus::TaggedSymbol,
            updated_at: Time,
            draft: T.nilable(Dodopayments::UpsellFunnelVersion),
            live_version: T.nilable(Dodopayments::UpsellFunnelVersion)
          }
        )
      end
      def to_hash
      end
    end
  end
end

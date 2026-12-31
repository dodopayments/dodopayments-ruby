# typed: strong

module Dodopayments
  module Models
    class UpsellFunnelListItem < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::UpsellFunnelListItem,
            Dodopayments::Internal::AnyHash
          )
        end

      sig { returns(String) }
      attr_accessor :id

      sig { returns(Time) }
      attr_accessor :created_at

      # For a live funnel, `true` means that it has changes to publish. Always `true`
      # for a funnel that is not live.
      sig { returns(T::Boolean) }
      attr_accessor :has_draft

      sig { returns(String) }
      attr_accessor :name

      sig { returns(Integer) }
      attr_accessor :offer_count

      # The status of an upsell funnel. Only a live funnel shows offers.
      sig { returns(Dodopayments::UpsellFunnelStatus::TaggedSymbol) }
      attr_accessor :status

      sig { returns(T::Array[Dodopayments::UpsellTriggerSummary]) }
      attr_accessor :triggers

      sig { returns(Time) }
      attr_accessor :updated_at

      sig { returns(T.nilable(String)) }
      attr_accessor :live_version_id

      # `triggers` and `offer_count` come from the live version, or from the draft of a
      # funnel that is not live.
      sig do
        params(
          id: String,
          created_at: Time,
          has_draft: T::Boolean,
          name: String,
          offer_count: Integer,
          status: Dodopayments::UpsellFunnelStatus::OrSymbol,
          triggers: T::Array[Dodopayments::UpsellTriggerSummary::OrHash],
          updated_at: Time,
          live_version_id: T.nilable(String)
        ).returns(T.attached_class)
      end
      def self.new(
        id:,
        created_at:,
        # For a live funnel, `true` means that it has changes to publish. Always `true`
        # for a funnel that is not live.
        has_draft:,
        name:,
        offer_count:,
        # The status of an upsell funnel. Only a live funnel shows offers.
        status:,
        triggers:,
        updated_at:,
        live_version_id: nil
      )
      end

      sig do
        override.returns(
          {
            id: String,
            created_at: Time,
            has_draft: T::Boolean,
            name: String,
            offer_count: Integer,
            status: Dodopayments::UpsellFunnelStatus::TaggedSymbol,
            triggers: T::Array[Dodopayments::UpsellTriggerSummary],
            updated_at: Time,
            live_version_id: T.nilable(String)
          }
        )
      end
      def to_hash
      end
    end
  end
end

# frozen_string_literal: true

module Dodopayments
  module Models
    # @see Dodopayments::Resources::UpsellFunnels#list
    class UpsellFunnelListItem < Dodopayments::Internal::Type::BaseModel
      # @!attribute id
      #
      #   @return [String]
      required :id, String

      # @!attribute created_at
      #
      #   @return [Time]
      required :created_at, Time

      # @!attribute has_draft
      #   For a live funnel, `true` means that it has changes to publish. Always `true`
      #   for a funnel that is not live.
      #
      #   @return [Boolean]
      required :has_draft, Dodopayments::Internal::Type::Boolean

      # @!attribute name
      #
      #   @return [String]
      required :name, String

      # @!attribute offer_count
      #
      #   @return [Integer]
      required :offer_count, Integer

      # @!attribute status
      #   The status of an upsell funnel. Only a live funnel shows offers.
      #
      #   @return [Symbol, Dodopayments::Models::UpsellFunnelStatus]
      required :status, enum: -> { Dodopayments::UpsellFunnelStatus }

      # @!attribute triggers
      #
      #   @return [Array<Dodopayments::Models::UpsellTriggerSummary>]
      required :triggers, -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::UpsellTriggerSummary] }

      # @!attribute updated_at
      #
      #   @return [Time]
      required :updated_at, Time

      # @!attribute live_version_id
      #
      #   @return [String, nil]
      optional :live_version_id, String, nil?: true

      # @!method initialize(id:, created_at:, has_draft:, name:, offer_count:, status:, triggers:, updated_at:, live_version_id: nil)
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::UpsellFunnelListItem} for more details.
      #
      #   `triggers` and `offer_count` come from the live version, or from the draft of a
      #   funnel that is not live.
      #
      #   @param id [String]
      #
      #   @param created_at [Time]
      #
      #   @param has_draft [Boolean] For a live funnel, `true` means that it has changes to publish. Always `true` fo
      #
      #   @param name [String]
      #
      #   @param offer_count [Integer]
      #
      #   @param status [Symbol, Dodopayments::Models::UpsellFunnelStatus] The status of an upsell funnel. Only a live funnel shows offers.
      #
      #   @param triggers [Array<Dodopayments::Models::UpsellTriggerSummary>]
      #
      #   @param updated_at [Time]
      #
      #   @param live_version_id [String, nil]
    end
  end
end

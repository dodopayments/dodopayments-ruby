# frozen_string_literal: true

module Dodopayments
  module Models
    # @see Dodopayments::Resources::UpsellFunnels#create
    class UpsellFunnel < Dodopayments::Internal::Type::BaseModel
      # @!attribute id
      #
      #   @return [String]
      required :id, String

      # @!attribute created_at
      #
      #   @return [Time]
      required :created_at, Time

      # @!attribute name
      #
      #   @return [String]
      required :name, String

      # @!attribute status
      #   The status of an upsell funnel. Only a live funnel shows offers.
      #
      #   @return [Symbol, Dodopayments::Models::UpsellFunnelStatus]
      required :status, enum: -> { Dodopayments::UpsellFunnelStatus }

      # @!attribute updated_at
      #
      #   @return [Time]
      required :updated_at, Time

      # @!attribute draft
      #   The changes that are not published. `null` when a live funnel has no changes.
      #
      #   @return [Dodopayments::Models::UpsellFunnelVersion, nil]
      optional :draft, -> { Dodopayments::UpsellFunnelVersion }, nil?: true

      # @!attribute live_version
      #   The version that customers see. `null` when the funnel is not live.
      #
      #   @return [Dodopayments::Models::UpsellFunnelVersion, nil]
      optional :live_version, -> { Dodopayments::UpsellFunnelVersion }, nil?: true

      # @!method initialize(id:, created_at:, name:, status:, updated_at:, draft: nil, live_version: nil)
      #   An upsell funnel with its live version and its draft.
      #
      #   @param id [String]
      #
      #   @param created_at [Time]
      #
      #   @param name [String]
      #
      #   @param status [Symbol, Dodopayments::Models::UpsellFunnelStatus] The status of an upsell funnel. Only a live funnel shows offers.
      #
      #   @param updated_at [Time]
      #
      #   @param draft [Dodopayments::Models::UpsellFunnelVersion, nil] The changes that are not published. `null` when a live funnel has no changes.
      #
      #   @param live_version [Dodopayments::Models::UpsellFunnelVersion, nil] The version that customers see. `null` when the funnel is not live.
    end
  end
end

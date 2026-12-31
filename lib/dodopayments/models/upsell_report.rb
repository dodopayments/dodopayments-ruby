# frozen_string_literal: true

module Dodopayments
  module Models
    # @see Dodopayments::Resources::UpsellFunnels#retrieve_report
    class UpsellReport < Dodopayments::Internal::Type::BaseModel
      # @!attribute edges
      #   The paths of the customers. An edge with no customer is not in the list.
      #
      #   @return [Array<Dodopayments::Models::UpsellReportEdge>]
      required :edges, -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::UpsellReportEdge] }

      # @!attribute journeys
      #   How many journeys started in the date range.
      #
      #   @return [Integer]
      required :journeys, Integer

      # @!attribute offers
      #   Each offer of the version, the first offer first.
      #
      #   @return [Array<Dodopayments::Models::UpsellReportOffer>]
      required :offers, -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::UpsellReportOffer] }

      # @!attribute version_no
      #
      #   @return [Integer]
      required :version_no, Integer

      # @!method initialize(edges:, journeys:, offers:, version_no:)
      #   The result of one version of a funnel.
      #
      #   @param edges [Array<Dodopayments::Models::UpsellReportEdge>] The paths of the customers. An edge with no customer is not in the list.
      #
      #   @param journeys [Integer] How many journeys started in the date range.
      #
      #   @param offers [Array<Dodopayments::Models::UpsellReportOffer>] Each offer of the version, the first offer first.
      #
      #   @param version_no [Integer]
    end
  end
end

# frozen_string_literal: true

module Dodopayments
  module Models
    # @see Dodopayments::Resources::UpsellFunnels#retrieve_report
    class UpsellFunnelRetrieveReportParams < Dodopayments::Internal::Type::BaseModel
      extend Dodopayments::Internal::Type::RequestParameters::Converter
      include Dodopayments::Internal::Type::RequestParameters

      # @!attribute id
      #
      #   @return [String]
      required :id, String

      # @!attribute from
      #   The report counts the journeys that started at or after this time. The default
      #   is 30 days before `to`.
      #
      #   @return [Time, nil]
      optional :from, Time

      # @!attribute to
      #   The end of the date range. The default is now, and a later time counts as now.
      #   The range can have a maximum of 366 days.
      #
      #   @return [Time, nil]
      optional :to, Time

      # @!attribute version
      #   The number of a published version. The default is the live version.
      #
      #   @return [Integer, nil]
      optional :version, Integer

      # @!method initialize(id:, from: nil, to: nil, version: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::UpsellFunnelRetrieveReportParams} for more details.
      #
      #   @param id [String]
      #
      #   @param from [Time] The report counts the journeys that started at or after this time. The default i
      #
      #   @param to [Time] The end of the date range. The default is now, and a later time counts as now. T
      #
      #   @param version [Integer] The number of a published version. The default is the live version.
      #
      #   @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end

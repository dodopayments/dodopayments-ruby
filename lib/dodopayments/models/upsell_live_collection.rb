# frozen_string_literal: true

module Dodopayments
  module Models
    class UpsellLiveCollection < Dodopayments::Internal::Type::BaseModel
      # @!attribute collection_id
      #
      #   @return [String]
      required :collection_id, String

      # @!attribute funnel_id
      #
      #   @return [String]
      required :funnel_id, String

      # @!attribute funnel_name
      #
      #   @return [String]
      required :funnel_name, String

      # @!method initialize(collection_id:, funnel_id:, funnel_name:)
      #   @param collection_id [String]
      #   @param funnel_id [String]
      #   @param funnel_name [String]
    end
  end
end

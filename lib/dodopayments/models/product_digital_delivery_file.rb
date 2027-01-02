# frozen_string_literal: true

module Dodopayments
  module Models
    class ProductDigitalDeliveryFile < Dodopayments::Internal::Type::BaseModel
      # @!attribute file_id
      #   Identifier of the uploaded file
      #
      #   @return [String]
      required :file_id, String

      # @!attribute file_name
      #   Name of the uploaded file
      #
      #   @return [String]
      required :file_name, String

      # @!attribute url
      #   URL for downloading the file
      #
      #   @return [String]
      required :url, String

      # @!method initialize(file_id:, file_name:, url:)
      #   @param file_id [String] Identifier of the uploaded file
      #
      #   @param file_name [String] Name of the uploaded file
      #
      #   @param url [String] URL for downloading the file
    end
  end
end

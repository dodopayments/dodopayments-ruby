# typed: strong

module Dodopayments
  module Models
    class ProductDigitalDeliveryFile < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::ProductDigitalDeliveryFile,
            Dodopayments::Internal::AnyHash
          )
        end

      # Identifier of the uploaded file
      sig { returns(String) }
      attr_accessor :file_id

      # Name of the uploaded file
      sig { returns(String) }
      attr_accessor :file_name

      # URL for downloading the file
      sig { returns(String) }
      attr_accessor :url

      sig do
        params(file_id: String, file_name: String, url: String).returns(
          T.attached_class
        )
      end
      def self.new(
        # Identifier of the uploaded file
        file_id:,
        # Name of the uploaded file
        file_name:,
        # URL for downloading the file
        url:
      )
      end

      sig do
        override.returns({ file_id: String, file_name: String, url: String })
      end
      def to_hash
      end
    end
  end
end

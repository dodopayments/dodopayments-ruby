# frozen_string_literal: true

module Dodopayments
  module Models
    module Disputes
      # The type of an evidence file.
      module EvidenceFileType
        extend Dodopayments::Internal::Type::Enum

        RECEIPT = :receipt
        CUSTOMER_COMMUNICATION = :customer_communication
        SHIPPING_DOCUMENTATION = :shipping_documentation
        SERVICE_DOCUMENTATION = :service_documentation
        REFUND_POLICY = :refund_policy
        CANCELLATION_POLICY = :cancellation_policy
        TERMS_OF_SERVICE = :terms_of_service
        ACCESS_ACTIVITY_LOG = :access_activity_log
        OTHER = :other

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end

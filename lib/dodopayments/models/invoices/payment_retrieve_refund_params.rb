# frozen_string_literal: true

module Dodopayments
  module Models
    module Invoices
      # @see Dodopayments::Resources::Invoices::Payments#retrieve_refund
      class PaymentRetrieveRefundParams < Dodopayments::Internal::Type::BaseModel
        extend Dodopayments::Internal::Type::RequestParameters::Converter
        include Dodopayments::Internal::Type::RequestParameters

        # @!attribute refund_id
        #
        #   @return [String]
        required :refund_id, String

        # @!attribute token
        #   The signed link token. A valid token for this record replaces the credential.
        #
        #   @return [String, nil]
        optional :token, String

        # @!method initialize(refund_id:, token: nil, request_options: {})
        #   @param refund_id [String]
        #
        #   @param token [String] The signed link token. A valid token for this record replaces the credential.
        #
        #   @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end

# typed: strong

module Dodopayments
  module Resources
    class Discounts
      class Customers
        # GET /discounts/{discount_id}/customers
        sig do
          params(
            discount_id: String,
            page_number: Integer,
            page_size: Integer,
            request_options: Dodopayments::RequestOptions::OrHash
          ).returns(
            Dodopayments::Internal::DefaultPageNumberPagination[
              Dodopayments::Discounts::DiscountCustomer
            ]
          )
        end
        def list(
          # Discount Id
          discount_id,
          # Page number (default = 0).
          page_number: nil,
          # Page size (default = 10, max = 100).
          page_size: nil,
          request_options: {}
        )
        end

        # Idempotently attaches customers to a discount's allowlist (backs
        # `customer_eligibility = 'specific'`). All `customer_ids` must already exist in
        # the caller's business; unknown/foreign ids reject the whole request with 422.
        sig do
          params(
            discount_id: String,
            customer_ids: T::Array[String],
            request_options: Dodopayments::RequestOptions::OrHash
          ).returns(Dodopayments::Models::Discounts::CustomerAttachResponse)
        end
        def attach(
          # Discount Id
          discount_id,
          # Customer IDs to attach (1..=1000). All must exist in the caller's business.
          customer_ids:,
          request_options: {}
        )
        end

        # DELETE /discounts/{discount_id}/customers/{customer_id}
        sig do
          params(
            customer_id: String,
            discount_id: String,
            request_options: Dodopayments::RequestOptions::OrHash
          ).void
        end
        def detach(
          # Customer Id
          customer_id,
          # Discount Id
          discount_id:,
          request_options: {}
        )
        end

        # @api private
        sig { params(client: Dodopayments::Client).returns(T.attached_class) }
        def self.new(client:)
        end
      end
    end
  end
end

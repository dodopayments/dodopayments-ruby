# frozen_string_literal: true

module Dodopayments
  module Resources
    class Discounts
      class Customers
        # GET /discounts/{discount_id}/customers
        #
        # @overload list(discount_id, page_number: nil, page_size: nil, request_options: {})
        #
        # @param discount_id [String] Discount Id
        #
        # @param page_number [Integer] Page number (default = 0).
        #
        # @param page_size [Integer] Page size (default = 10, max = 100).
        #
        # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Dodopayments::Internal::DefaultPageNumberPagination<Dodopayments::Models::Discounts::DiscountCustomer>]
        #
        # @see Dodopayments::Models::Discounts::CustomerListParams
        def list(discount_id, params = {})
          parsed, options = Dodopayments::Discounts::CustomerListParams.dump_request(params)
          query = Dodopayments::Internal::Util.encode_query_params(parsed)
          @client.request(
            method: :get,
            path: ["discounts/%1$s/customers", discount_id],
            query: query,
            page: Dodopayments::Internal::DefaultPageNumberPagination,
            model: Dodopayments::Discounts::DiscountCustomer,
            options: options
          )
        end

        # Idempotently attaches customers to a discount's allowlist (backs
        # `customer_eligibility = 'specific'`). All `customer_ids` must already exist in
        # the caller's business; unknown/foreign ids reject the whole request with 422.
        #
        # @overload attach(discount_id, customer_ids:, request_options: {})
        #
        # @param discount_id [String] Discount Id
        #
        # @param customer_ids [Array<String>] Customer IDs to attach (1..=1000). All must exist in the caller's business.
        #
        # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Dodopayments::Models::Discounts::CustomerAttachResponse]
        #
        # @see Dodopayments::Models::Discounts::CustomerAttachParams
        def attach(discount_id, params)
          parsed, options = Dodopayments::Discounts::CustomerAttachParams.dump_request(params)
          @client.request(
            method: :post,
            path: ["discounts/%1$s/customers", discount_id],
            body: parsed,
            model: Dodopayments::Models::Discounts::CustomerAttachResponse,
            options: options
          )
        end

        # DELETE /discounts/{discount_id}/customers/{customer_id}
        #
        # @overload detach(customer_id, discount_id:, request_options: {})
        #
        # @param customer_id [String] Customer Id
        #
        # @param discount_id [String] Discount Id
        #
        # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [nil]
        #
        # @see Dodopayments::Models::Discounts::CustomerDetachParams
        def detach(customer_id, params)
          parsed, options = Dodopayments::Discounts::CustomerDetachParams.dump_request(params)
          discount_id =
            parsed.delete(:discount_id) do
              raise ArgumentError.new("missing required path argument #{_1}")
            end
          @client.request(
            method: :delete,
            path: ["discounts/%1$s/customers/%2$s", discount_id, customer_id],
            model: NilClass,
            options: options
          )
        end

        # @api private
        #
        # @param client [Dodopayments::Client]
        def initialize(client:)
          @client = client
        end
      end
    end
  end
end

# frozen_string_literal: true

module Dodopayments
  module Resources
    class Customers
      # @return [Dodopayments::Resources::Customers::CustomerPortal]
      attr_reader :customer_portal

      # @return [Dodopayments::Resources::Customers::Wallets]
      attr_reader :wallets

      # @return [Dodopayments::Resources::Customers::Emails]
      attr_reader :emails

      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::CustomerCreateParams} for more details.
      #
      # @overload create(email:, name:, metadata: nil, phone_number: nil, preferred_locale: nil, request_options: {})
      #
      # @param email [String]
      #
      # @param name [String]
      #
      # @param metadata [Hash{Symbol=>String, Float, Boolean}] Additional metadata for the customer
      #
      # @param phone_number [String, nil]
      #
      # @param preferred_locale [Symbol, Dodopayments::Models::Locale, nil] The language of the customer emails, a code from `GET /locales`. With no value,
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::Customer]
      #
      # @see Dodopayments::Models::CustomerCreateParams
      def create(params)
        parsed, options = Dodopayments::CustomerCreateParams.dump_request(params)
        @client.request(
          method: :post,
          path: "customers",
          body: parsed,
          model: Dodopayments::Customer,
          options: options
        )
      end

      # @overload retrieve(customer_id, request_options: {})
      #
      # @param customer_id [String] Customer Id
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::Customer]
      #
      # @see Dodopayments::Models::CustomerRetrieveParams
      def retrieve(customer_id, params = {})
        @client.request(
          method: :get,
          path: ["customers/%1$s", customer_id],
          model: Dodopayments::Customer,
          options: params[:request_options]
        )
      end

      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::CustomerUpdateParams} for more details.
      #
      # @overload update(customer_id, email: nil, metadata: nil, name: nil, phone_number: nil, preferred_locale: nil, request_options: {})
      #
      # @param customer_id [String] Customer Id
      #
      # @param email [String, nil]
      #
      # @param metadata [Hash{Symbol=>String, Float, Boolean}, nil] Additional metadata for the customer
      #
      # @param name [String, nil]
      #
      # @param phone_number [String, nil]
      #
      # @param preferred_locale [Symbol, Dodopayments::Models::Locale, nil] The language of the customer emails, a code from `GET /locales`. A value replace
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::Customer]
      #
      # @see Dodopayments::Models::CustomerUpdateParams
      def update(customer_id, params = {})
        parsed, options = Dodopayments::CustomerUpdateParams.dump_request(params)
        @client.request(
          method: :patch,
          path: ["customers/%1$s", customer_id],
          body: parsed,
          model: Dodopayments::Customer,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::CustomerListParams} for more details.
      #
      # @overload list(billing_country: nil, created_at_gte: nil, created_at_lte: nil, email: nil, has_active_subscription: nil, has_succeeded_payment: nil, name: nil, page_number: nil, page_size: nil, q: nil, sort_by: nil, sort_order: nil, request_options: {})
      #
      # @param billing_country [Array<Symbol, Dodopayments::Models::CustomerListParams::BillingCountry>] Filter by billing country. Each customer in the list has a minimum of one paymen
      #
      # @param created_at_gte [Time] Filter customers created on or after this timestamp
      #
      # @param created_at_lte [Time] Filter customers created on or before this timestamp
      #
      # @param email [String] Filter by customer email
      #
      # @param has_active_subscription [Boolean] With `true`, the list has only the customers with a minimum of one subscription
      #
      # @param has_succeeded_payment [Boolean] With `true`, the list has only the customers with a minimum of one succeeded pay
      #
      # @param name [String] Filter by customer name (partial match, case-insensitive)
      #
      # @param page_number [Integer] Page number default is 0
      #
      # @param page_size [Integer] Page size default is 10 max is 100
      #
      # @param q [String] Find the customers that contain this text in the customer id, the name or the em
      #
      # @param sort_by [Symbol, Dodopayments::Models::CustomerListParams::SortBy] The field that sets the order of the list. The default is `created_at`. Customer
      #
      # @param sort_order [Symbol, Dodopayments::Models::CustomerListParams::SortOrder] The direction of the sort. The default is `desc`.
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Internal::DefaultPageNumberPagination<Dodopayments::Models::Customer>]
      #
      # @see Dodopayments::Models::CustomerListParams
      def list(params = {})
        parsed, options = Dodopayments::CustomerListParams.dump_request(params)
        query = Dodopayments::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "customers",
          query: query,
          page: Dodopayments::Internal::DefaultPageNumberPagination,
          model: Dodopayments::Customer,
          options: options
        )
      end

      # @overload delete_payment_method(payment_method_id, customer_id:, request_options: {})
      #
      # @param payment_method_id [String] Payment Method Id
      #
      # @param customer_id [String] Customer Id
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [nil]
      #
      # @see Dodopayments::Models::CustomerDeletePaymentMethodParams
      def delete_payment_method(payment_method_id, params)
        parsed, options = Dodopayments::CustomerDeletePaymentMethodParams.dump_request(params)
        customer_id =
          parsed.delete(:customer_id) do
            raise ArgumentError.new("missing required path argument #{_1}")
          end
        @client.request(
          method: :delete,
          path: ["customers/%1$s/payment-methods/%2$s", customer_id, payment_method_id],
          model: NilClass,
          options: options
        )
      end

      # List all credit entitlements for a customer with their current balances
      #
      # @overload list_credit_entitlements(customer_id, request_options: {})
      #
      # @param customer_id [String] Customer ID
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::CustomerListCreditEntitlementsResponse]
      #
      # @see Dodopayments::Models::CustomerListCreditEntitlementsParams
      def list_credit_entitlements(customer_id, params = {})
        @client.request(
          method: :get,
          path: ["customers/%1$s/credit-entitlements", customer_id],
          model: Dodopayments::Models::CustomerListCreditEntitlementsResponse,
          options: params[:request_options]
        )
      end

      # List all of a customer's entitlement grants across every entitlement. One row
      # per grant.
      #
      # @overload list_entitlement_grants(customer_id, integration_type: nil, page_number: nil, page_size: nil, status: nil, request_options: {})
      #
      # @param customer_id [String] Customer ID
      #
      # @param integration_type [Symbol, Dodopayments::Models::CustomerListEntitlementGrantsParams::IntegrationType] Filter by integration type (e.g. `feature_flag`)
      #
      # @param page_number [Integer] Page number (default 0)
      #
      # @param page_size [Integer] Page size (default 10, max 100)
      #
      # @param status [Symbol, Dodopayments::Models::CustomerListEntitlementGrantsParams::Status] Filter by grant status
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Internal::DefaultPageNumberPagination<Dodopayments::Models::Entitlements::EntitlementGrant>]
      #
      # @see Dodopayments::Models::CustomerListEntitlementGrantsParams
      def list_entitlement_grants(customer_id, params = {})
        parsed, options = Dodopayments::CustomerListEntitlementGrantsParams.dump_request(params)
        query = Dodopayments::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: ["customers/%1$s/entitlement-grants", customer_id],
          query: query,
          page: Dodopayments::Internal::DefaultPageNumberPagination,
          model: Dodopayments::Entitlements::EntitlementGrant,
          options: options
        )
      end

      # List all entitlement grants delivered (or in flight) to a customer.
      #
      # @overload list_entitlements(customer_id, request_options: {})
      #
      # @param customer_id [String] Customer ID
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::CustomerListEntitlementsResponse]
      #
      # @see Dodopayments::Models::CustomerListEntitlementsParams
      def list_entitlements(customer_id, params = {})
        @client.request(
          method: :get,
          path: ["customers/%1$s/entitlements", customer_id],
          model: Dodopayments::Models::CustomerListEntitlementsResponse,
          options: params[:request_options]
        )
      end

      # @overload retrieve_payment_methods(customer_id, billing_country: nil, currency: nil, request_options: {})
      #
      # @param customer_id [String] Customer Id
      #
      # @param billing_country [Symbol, Dodopayments::Models::CountryCode] ISO country code alpha2 variant
      #
      # @param currency [Symbol, Dodopayments::Models::Currency]
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::CustomerRetrievePaymentMethodsResponse]
      #
      # @see Dodopayments::Models::CustomerRetrievePaymentMethodsParams
      def retrieve_payment_methods(customer_id, params = {})
        parsed, options = Dodopayments::CustomerRetrievePaymentMethodsParams.dump_request(params)
        query = Dodopayments::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: ["customers/%1$s/payment-methods", customer_id],
          query: query,
          model: Dodopayments::Models::CustomerRetrievePaymentMethodsResponse,
          options: options
        )
      end

      # @api private
      #
      # @param client [Dodopayments::Client]
      def initialize(client:)
        @client = client
        @customer_portal = Dodopayments::Resources::Customers::CustomerPortal.new(client: client)
        @wallets = Dodopayments::Resources::Customers::Wallets.new(client: client)
        @emails = Dodopayments::Resources::Customers::Emails.new(client: client)
      end
    end
  end
end

# typed: strong

module Dodopayments
  module Resources
    class Customers
      sig { returns(Dodopayments::Resources::Customers::CustomerPortal) }
      attr_reader :customer_portal

      sig { returns(Dodopayments::Resources::Customers::Wallets) }
      attr_reader :wallets

      sig { returns(Dodopayments::Resources::Customers::Emails) }
      attr_reader :emails

      sig do
        params(
          email: String,
          name: String,
          metadata: T::Hash[Symbol, Dodopayments::MetadataItem::Variants],
          phone_number: T.nilable(String),
          preferred_locale: T.nilable(Dodopayments::Locale::OrSymbol),
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::Customer)
      end
      def create(
        email:,
        name:,
        # Additional metadata for the customer
        metadata: nil,
        phone_number: nil,
        # The language of the customer emails, a code from `GET /locales`. With no value,
        # the emails are in English until a checkout or the customer portal sets a
        # language.
        preferred_locale: nil,
        request_options: {}
      )
      end

      sig do
        params(
          customer_id: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::Customer)
      end
      def retrieve(
        # Customer Id
        customer_id,
        request_options: {}
      )
      end

      sig do
        params(
          customer_id: String,
          email: T.nilable(String),
          metadata:
            T.nilable(T::Hash[Symbol, Dodopayments::MetadataItem::Variants]),
          name: T.nilable(String),
          phone_number: T.nilable(String),
          preferred_locale: T.nilable(Dodopayments::Locale::OrSymbol),
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::Customer)
      end
      def update(
        # Customer Id
        customer_id,
        email: nil,
        # Additional metadata for the customer
        metadata: nil,
        name: nil,
        phone_number: nil,
        # The language of the customer emails, a code from `GET /locales`. A value
        # replaces the current language, and `null` removes it. Send this field only to
        # change the language on purpose. With no language, the emails are in English.
        preferred_locale: nil,
        request_options: {}
      )
      end

      sig do
        params(
          billing_country:
            T::Array[
              Dodopayments::CustomerListParams::BillingCountry::OrSymbol
            ],
          created_at_gte: Time,
          created_at_lte: Time,
          email: String,
          has_active_subscription: T::Boolean,
          has_succeeded_payment: T::Boolean,
          name: String,
          page_number: Integer,
          page_size: Integer,
          q: String,
          sort_by: Dodopayments::CustomerListParams::SortBy::OrSymbol,
          sort_order: Dodopayments::CustomerListParams::SortOrder::OrSymbol,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(
          Dodopayments::Internal::DefaultPageNumberPagination[
            Dodopayments::Customer
          ]
        )
      end
      def list(
        # Filter by billing country. Each customer in the list has a minimum of one
        # payment with one of these countries.
        billing_country: nil,
        # Filter customers created on or after this timestamp
        created_at_gte: nil,
        # Filter customers created on or before this timestamp
        created_at_lte: nil,
        # Filter by customer email
        email: nil,
        # With `true`, the list has only the customers with a minimum of one subscription
        # that gives access: status `active` or `past_due`. With `false`, the list has
        # only the customers with no such subscription.
        has_active_subscription: nil,
        # With `true`, the list has only the customers with a minimum of one succeeded
        # payment. With `false`, the list has only the customers with no succeeded
        # payment.
        has_succeeded_payment: nil,
        # Filter by customer name (partial match, case-insensitive)
        name: nil,
        # Page number default is 0
        page_number: nil,
        # Page size default is 10 max is 100
        page_size: nil,
        # Find the customers that contain this text in the customer id, the name or the
        # email. The text has 3 to 100 characters.
        q: nil,
        # The field that sets the order of the list. The default is `created_at`.
        # Customers with the same value are in `created_at` order, then in `customer_id`
        # order. These orders also follow `sort_order`.
        sort_by: nil,
        # The direction of the sort. The default is `desc`.
        sort_order: nil,
        request_options: {}
      )
      end

      sig do
        params(
          payment_method_id: String,
          customer_id: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).void
      end
      def delete_payment_method(
        # Payment Method Id
        payment_method_id,
        # Customer Id
        customer_id:,
        request_options: {}
      )
      end

      # List all credit entitlements for a customer with their current balances
      sig do
        params(
          customer_id: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::Models::CustomerListCreditEntitlementsResponse)
      end
      def list_credit_entitlements(
        # Customer ID
        customer_id,
        request_options: {}
      )
      end

      # List all of a customer's entitlement grants across every entitlement. One row
      # per grant.
      sig do
        params(
          customer_id: String,
          integration_type:
            Dodopayments::CustomerListEntitlementGrantsParams::IntegrationType::OrSymbol,
          page_number: Integer,
          page_size: Integer,
          status:
            Dodopayments::CustomerListEntitlementGrantsParams::Status::OrSymbol,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(
          Dodopayments::Internal::DefaultPageNumberPagination[
            Dodopayments::Entitlements::EntitlementGrant
          ]
        )
      end
      def list_entitlement_grants(
        # Customer ID
        customer_id,
        # Filter by integration type (e.g. `feature_flag`)
        integration_type: nil,
        # Page number (default 0)
        page_number: nil,
        # Page size (default 10, max 100)
        page_size: nil,
        # Filter by grant status
        status: nil,
        request_options: {}
      )
      end

      # List all entitlement grants delivered (or in flight) to a customer.
      sig do
        params(
          customer_id: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::Models::CustomerListEntitlementsResponse)
      end
      def list_entitlements(
        # Customer ID
        customer_id,
        request_options: {}
      )
      end

      sig do
        params(
          customer_id: String,
          billing_country: Dodopayments::CountryCode::OrSymbol,
          currency: Dodopayments::Currency::OrSymbol,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::Models::CustomerRetrievePaymentMethodsResponse)
      end
      def retrieve_payment_methods(
        # Customer Id
        customer_id,
        # ISO country code alpha2 variant
        billing_country: nil,
        currency: nil,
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

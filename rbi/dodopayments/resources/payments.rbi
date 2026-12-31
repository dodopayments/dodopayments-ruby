# typed: strong

module Dodopayments
  module Resources
    class Payments
      sig do
        params(
          billing: Dodopayments::BillingAddress::OrHash,
          customer:
            T.any(
              Dodopayments::AttachExistingCustomer::OrHash,
              Dodopayments::NewCustomer::OrHash
            ),
          product_cart: T::Array[Dodopayments::OneTimeProductCartItem::OrHash],
          adaptive_currency_fees_inclusive: T.nilable(T::Boolean),
          allow_upsell: T.nilable(T::Boolean),
          allowed_payment_method_types:
            T.nilable(T::Array[Dodopayments::PaymentMethodTypes::OrSymbol]),
          billing_currency: T.nilable(Dodopayments::Currency::OrSymbol),
          customer_business_name: T.nilable(String),
          discount_code: T.nilable(String),
          discount_codes: T.nilable(T::Array[String]),
          force_3ds: T.nilable(T::Boolean),
          metadata: T::Hash[Symbol, Dodopayments::MetadataItem::Variants],
          payment_link: T.nilable(T::Boolean),
          payment_method_id: T.nilable(String),
          redirect_immediately: T::Boolean,
          require_phone_number: T::Boolean,
          return_url: T.nilable(String),
          short_link: T.nilable(T::Boolean),
          show_saved_payment_methods: T::Boolean,
          tax_id: T.nilable(String),
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::Models::PaymentCreateResponse)
      end
      def create(
        # Billing address details for the payment
        billing:,
        # Customer information for the payment
        customer:,
        # List of products in the cart. Must contain at least 1 and at most 100 items.
        product_cart:,
        # Whether adaptive currency fees should be included in the price (true) or added
        # on top (false). If not specified, defaults to the business-level setting.
        adaptive_currency_fees_inclusive: nil,
        # If false, the customer gets no upsell offers after this purchase. The offers
        # come from the live upsell funnel of a product in the cart. You must also set
        # `payment_link` to true.
        #
        # Default is true
        allow_upsell: nil,
        # List of payment methods allowed during checkout.
        #
        # Customers will **never** see payment methods that are **not** in this list.
        # However, adding a method here **does not guarantee** customers will see it.
        # Availability still depends on other factors (e.g., customer location, merchant
        # settings).
        allowed_payment_method_types: nil,
        # Fix the currency in which the end customer is billed. If Dodo Payments cannot
        # support that currency for this transaction, it will not proceed
        billing_currency: nil,
        # Optional business / legal name associated with the tax id. When provided
        # together with a valid tax id for a B2B purchase, this name is rendered on the
        # invoice instead of the customer's personal name.
        customer_business_name: nil,
        # DEPRECATED: Use discount_codes instead. Cannot be used together with
        # discount_codes.
        discount_code: nil,
        # Stacked discount codes to apply, in order of application. Max 20. Cannot be used
        # together with discount_code.
        discount_codes: nil,
        # Override merchant default 3DS behaviour for this payment
        force_3ds: nil,
        # Additional metadata associated with the payment. Defaults to empty if not
        # provided.
        metadata: nil,
        # Whether to generate a payment link. Defaults to false if not specified.
        payment_link: nil,
        # Optional payment method ID to use for this payment. If provided, customer_id
        # must also be provided. The payment method will be validated for eligibility with
        # the payment's currency.
        payment_method_id: nil,
        # If true, redirects the customer immediately after payment completion False by
        # default
        redirect_immediately: nil,
        # If true, the customer's phone number is required to create this payment.
        # Typically set alongside `payment_link=true` so merchants can enforce phone
        # collection on the hosted payment page. Defaults to false.
        require_phone_number: nil,
        # Optional URL to redirect the customer after payment. Must be a valid URL if
        # provided.
        return_url: nil,
        # If true, returns a shortened payment link. Defaults to false if not specified.
        short_link: nil,
        # Display saved payment methods of a returning customer False by default
        show_saved_payment_methods: nil,
        # Tax ID in case the payment is B2B. If tax id validation fails the payment
        # creation will fail
        tax_id: nil,
        request_options: {}
      )
      end

      sig do
        params(
          payment_id: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::Payment)
      end
      def retrieve(
        # Payment Id
        payment_id,
        request_options: {}
      )
      end

      sig do
        params(
          billing_country:
            T::Array[Dodopayments::PaymentListParams::BillingCountry::OrSymbol],
          brand_id: String,
          card_network: T::Array[String],
          created_at_gte: Time,
          created_at_lte: Time,
          currency: Dodopayments::PaymentListParams::Currency::OrSymbol,
          customer_id: String,
          has_dispute: T::Boolean,
          has_refund: T::Boolean,
          page_number: Integer,
          page_size: Integer,
          payment_method_type: T::Array[String],
          product_id: String,
          q: String,
          sort_by: Dodopayments::PaymentListParams::SortBy::OrSymbol,
          sort_order: Dodopayments::PaymentListParams::SortOrder::OrSymbol,
          status: Dodopayments::PaymentListParams::Status::OrSymbol,
          statuses: T::Array[Dodopayments::IntentStatus::OrSymbol],
          subscription_id: String,
          total_amount_gte: Integer,
          total_amount_lte: Integer,
          upsell: T::Boolean,
          upsell_journey_id: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(
          Dodopayments::Internal::DefaultPageNumberPagination[
            Dodopayments::Models::PaymentListResponse
          ]
        )
      end
      def list(
        # Filter by the billing country. Each payment in the list has one of these
        # countries.
        billing_country: nil,
        # filter by Brand id
        brand_id: nil,
        # Filter by the card network, for example `Visa` or `Mastercard`. The filter
        # ignores the case of letters. Each payment in the list has one of these networks.
        card_network: nil,
        # Get events after this created time
        created_at_gte: nil,
        # Get events created before this time
        created_at_lte: nil,
        # Filter by currency
        currency: nil,
        # Filter by customer id
        customer_id: nil,
        # With `true`, the list has only the payments with a minimum of one dispute. With
        # `false`, the list has only the payments with no dispute.
        has_dispute: nil,
        # With `true`, the list has only the payments with a minimum of one succeeded
        # refund. With `false`, the list has only the payments with no succeeded refund.
        has_refund: nil,
        # Page number default is 0. Capped to bound OFFSET-based deep pagination, which
        # forces Postgres to scan and discard every preceding row.
        page_number: nil,
        # Page size default is 10 max is 100
        page_size: nil,
        # Filter by the payment method type, for example `credit`, `apple_pay` or
        # `upi_collect`. Each payment in the list has one of these types.
        payment_method_type: nil,
        # Filter by product id
        product_id: nil,
        # Find the payments that contain this text in the payment id, the metadata, or the
        # id, name or email of the customer. The text has 3 to 100 characters.
        q: nil,
        # The field that sets the order of the list. The default is `created_at`. With no
        # `currency` filter, `amount` compares the stored USD equivalent of each payment,
        # at the exchange rate on the payment date. Thus two payments in one currency can
        # be in a different order than their `total_amount`, because the rates on their
        # dates are different. For some adaptive pricing payments, the stored value does
        # not include the adaptive pricing fee. With a `currency` filter, `amount`
        # compares `total_amount`. Payments with the same value are in `created_at` order,
        # then in `payment_id` order. These orders also follow `sort_order`.
        sort_by: nil,
        # The direction of the sort. The default is `desc`.
        sort_order: nil,
        # Filter by status
        status: nil,
        # Filter by more than one status. Each payment in the list has one of these
        # statuses. With `status`, each payment must also have that status.
        statuses: nil,
        # Filter by subscription id
        subscription_id: nil,
        # Get the payments with a `total_amount` that is equal to or more than this value,
        # in the smallest unit of the payment currency.
        total_amount_gte: nil,
        # Get the payments with a `total_amount` that is equal to or less than this value,
        # in the smallest unit of the payment currency.
        total_amount_lte: nil,
        # With `true`, the list has only the payments of accepted upsell offers. With
        # `false`, the list has only the other payments.
        upsell: nil,
        # Filter by the upsell journey. The list has each payment of its offers, also a
        # failed one. It does not have the first payment of the journey.
        upsell_journey_id: nil,
        request_options: {}
      )
      end

      sig do
        params(
          payment_id: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::Payment)
      end
      def cancel(
        # Id of the open payment
        payment_id,
        request_options: {}
      )
      end

      sig do
        params(
          payment_id: String,
          currency: Dodopayments::Currency::OrSymbol,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::Models::PaymentRetrieveLineItemsResponse)
      end
      def retrieve_line_items(
        # Payment Id
        payment_id,
        # The currency of the amounts. It must be the currency that the customer paid in.
        # Without it, the amounts are in the settlement currency.
        currency: nil,
        request_options: {}
      )
      end

      sig do
        params(
          payment_id: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::ManualRetryState)
      end
      def retrieve_retry_state(
        # Id of the failed payment
        payment_id,
        request_options: {}
      )
      end

      sig do
        params(
          payment_id: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::ManualRetry)
      end
      def retry_(
        # Id of the failed payment
        payment_id,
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

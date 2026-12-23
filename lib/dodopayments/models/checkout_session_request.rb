# frozen_string_literal: true

module Dodopayments
  module Models
    class CheckoutSessionRequest < Dodopayments::Internal::Type::BaseModel
      # @!attribute product_cart
      #   The products of the checkout. A cart holds at most 20 of them, one-time and
      #   subscription products together. An empty cart is valid for the
      #   product-collection flow, where the customer chooses the product later.
      #
      #   @return [Array<Dodopayments::Models::ProductItemReq>]
      required :product_cart, -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::ProductItemReq] }

      # @!attribute allowed_payment_method_types
      #   Customers will never see payment methods that are not in this list. However,
      #   adding a method here does not guarantee customers will see it. Availability
      #   still depends on other factors (e.g., customer location, merchant settings).
      #
      #   Disclaimar: Always provide 'credit' and 'debit' as a fallback. If all payment
      #   methods are unavailable, checkout session will fail.
      #
      #   @return [Array<Symbol, Dodopayments::Models::PaymentMethodTypes>, nil]
      optional :allowed_payment_method_types,
               -> { Dodopayments::Internal::Type::ArrayOf[enum: Dodopayments::PaymentMethodTypes] },
               nil?: true

      # @!attribute billing_address
      #   Billing address information for the session
      #
      #   @return [Dodopayments::Models::CheckoutSessionBillingAddress, nil]
      optional :billing_address, -> { Dodopayments::CheckoutSessionBillingAddress }, nil?: true

      # @!attribute billing_currency
      #   The currency to charge the customer in.
      #
      #   Adaptive pricing must be enabled for the business. The customer then pays in
      #   this currency. If you do not set it, the currency comes from the billing
      #   country.
      #
      #   If adaptive pricing is disabled, the API discards this field. The currency then
      #   comes from the product price, or from the billing country.
      #
      #   @return [Symbol, Dodopayments::Models::Currency, nil]
      optional :billing_currency, enum: -> { Dodopayments::Currency }, nil?: true

      # @!attribute cancel_url
      #   The URL to redirect the customer if they cancel or go back from the checkout. If
      #   not provided, the back button will not be displayed.
      #
      #   @return [String, nil]
      optional :cancel_url, String, nil?: true

      # @!attribute confirm
      #   If confirm is true, all the details will be finalized. If required data is
      #   missing, an API error is thrown.
      #
      #   @return [Boolean, nil]
      optional :confirm, Dodopayments::Internal::Type::Boolean

      # @!attribute custom_fields
      #   Custom fields to collect from customer during checkout (max 5 fields)
      #
      #   @return [Array<Dodopayments::Models::CustomField>, nil]
      optional :custom_fields,
               -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::CustomField] },
               nil?: true

      # @!attribute customer
      #   Customer details for the session
      #
      #   @return [Dodopayments::Models::AttachExistingCustomer, Dodopayments::Models::NewCustomer, nil]
      optional :customer, union: -> { Dodopayments::CustomerRequest }, nil?: true

      # @!attribute customer_business_name
      #   Optional business / legal name associated with the tax id. When provided
      #   together with a valid tax id for a B2B purchase, this name is rendered on the
      #   invoice instead of the customer's personal name.
      #
      #   @return [String, nil]
      optional :customer_business_name, String, nil?: true

      # @!attribute customization
      #   Customization for the checkout session page
      #
      #   @return [Dodopayments::Models::CheckoutSessionCustomization, nil]
      optional :customization, -> { Dodopayments::CheckoutSessionCustomization }

      # @!attribute discount_code
      #   @deprecated Use `discount_id` instead.
      #
      #   DEPRECATED: Use discount_codes instead. Cannot be used together with
      #   discount_codes.
      #
      #   @return [String, nil]
      optional :discount_code, String, nil?: true

      # @!attribute discount_codes
      #   Stacked discount codes to apply, in order. Max 20. Cannot be used together with
      #   discount_code.
      #
      #   @return [Array<String>, nil]
      optional :discount_codes, Dodopayments::Internal::Type::ArrayOf[String], nil?: true

      # @!attribute feature_flags
      #
      #   @return [Dodopayments::Models::CheckoutSessionFlags, nil]
      optional :feature_flags, -> { Dodopayments::CheckoutSessionFlags }

      # @!attribute force_3ds
      #   Override merchant default 3DS behaviour for this session
      #
      #   @return [Boolean, nil]
      optional :force_3ds, Dodopayments::Internal::Type::Boolean, nil?: true

      # @!attribute mandate_min_amount_inr_paise
      #   Override the merchant-level mandate floor (in INR paise) for INR e-mandates on
      #   Indian-card recurring payments. The mandate amount sent to the processor is
      #   `max(this_floor, actual_billing_amount)`, so this is effectively the
      #   customer-facing authorization ceiling whenever billing is lower. When unset, the
      #   merchant setting applies; when that's also unset, the system default of ₹15,000
      #   applies.
      #
      #   @return [Integer, nil]
      optional :mandate_min_amount_inr_paise, Integer, nil?: true

      # @!attribute metadata
      #   Additional metadata associated with the payment. Defaults to empty if not
      #   provided.
      #
      #   @return [Hash{Symbol=>String, Float, Boolean}, nil]
      optional :metadata,
               -> { Dodopayments::Internal::Type::HashOf[union: Dodopayments::MetadataItem] },
               nil?: true

      # @!attribute minimal_address
      #   If true, only zipcode is required when confirm is true; other address fields
      #   remain optional
      #
      #   Default is true when the session uses the single-page flow. Otherwise, default
      #   is false.
      #
      #   @return [Boolean, nil]
      optional :minimal_address, Dodopayments::Internal::Type::Boolean, nil?: true

      # @!attribute payment_method_id
      #   Optional payment method ID to use for this checkout session. Only allowed when
      #   `confirm` is true. If provided, existing customer id must also be provided.
      #
      #   @return [String, nil]
      optional :payment_method_id, String, nil?: true

      # @!attribute product_collection_id
      #   Product collection ID for collection-based checkout flow
      #
      #   @return [String, nil]
      optional :product_collection_id, String, nil?: true

      # @!attribute return_url
      #   The url to redirect after payment failure or success.
      #
      #   @return [String, nil]
      optional :return_url, String, nil?: true

      # @!attribute session_expires_in_minutes
      #   The time in minutes from creation until the checkout session expires. The
      #   minimum is 15 and the maximum is 1440 (24 hours). The default is 1440. Omit this
      #   field when `confirm` is true. It does not change the payment deadline. A payment
      #   can finish after `checkout_session.expired`. Always treat `payment.succeeded` as
      #   proof of payment.
      #
      #   @return [Integer, nil]
      optional :session_expires_in_minutes, Integer, nil?: true

      # @!attribute short_link
      #   If true, returns a shortened checkout URL. Defaults to false if not specified.
      #
      #   @return [Boolean, nil]
      optional :short_link, Dodopayments::Internal::Type::Boolean

      # @!attribute show_saved_payment_methods
      #   Display saved payment methods of a returning customer False by default
      #
      #   @return [Boolean, nil]
      optional :show_saved_payment_methods, Dodopayments::Internal::Type::Boolean

      # @!attribute subscription_data
      #
      #   @return [Dodopayments::Models::SubscriptionData, nil]
      optional :subscription_data, -> { Dodopayments::SubscriptionData }, nil?: true

      # @!attribute tax_id
      #   Tax ID for the customer (e.g. VAT number). Requires billing_address with
      #   country.
      #
      #   @return [String, nil]
      optional :tax_id, String, nil?: true

      # @!method initialize(product_cart:, allowed_payment_method_types: nil, billing_address: nil, billing_currency: nil, cancel_url: nil, confirm: nil, custom_fields: nil, customer: nil, customer_business_name: nil, customization: nil, discount_code: nil, discount_codes: nil, feature_flags: nil, force_3ds: nil, mandate_min_amount_inr_paise: nil, metadata: nil, minimal_address: nil, payment_method_id: nil, product_collection_id: nil, return_url: nil, session_expires_in_minutes: nil, short_link: nil, show_saved_payment_methods: nil, subscription_data: nil, tax_id: nil)
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::CheckoutSessionRequest} for more details.
      #
      #   @param product_cart [Array<Dodopayments::Models::ProductItemReq>] The products of the checkout. A cart holds at most 20 of them, one-time and
      #
      #   @param allowed_payment_method_types [Array<Symbol, Dodopayments::Models::PaymentMethodTypes>, nil] Customers will never see payment methods that are not in this list.
      #
      #   @param billing_address [Dodopayments::Models::CheckoutSessionBillingAddress, nil] Billing address information for the session
      #
      #   @param billing_currency [Symbol, Dodopayments::Models::Currency, nil] The currency to charge the customer in.
      #
      #   @param cancel_url [String, nil] The URL to redirect the customer if they cancel or go back from the checkout.
      #
      #   @param confirm [Boolean] If confirm is true, all the details will be finalized. If required data is missi
      #
      #   @param custom_fields [Array<Dodopayments::Models::CustomField>, nil] Custom fields to collect from customer during checkout (max 5 fields)
      #
      #   @param customer [Dodopayments::Models::AttachExistingCustomer, Dodopayments::Models::NewCustomer, nil] Customer details for the session
      #
      #   @param customer_business_name [String, nil] Optional business / legal name associated with the tax id. When provided
      #
      #   @param customization [Dodopayments::Models::CheckoutSessionCustomization] Customization for the checkout session page
      #
      #   @param discount_code [String, nil] DEPRECATED: Use discount_codes instead. Cannot be used together with discount_co
      #
      #   @param discount_codes [Array<String>, nil] Stacked discount codes to apply, in order. Max 20.
      #
      #   @param feature_flags [Dodopayments::Models::CheckoutSessionFlags]
      #
      #   @param force_3ds [Boolean, nil] Override merchant default 3DS behaviour for this session
      #
      #   @param mandate_min_amount_inr_paise [Integer, nil] Override the merchant-level mandate floor (in INR paise) for INR
      #
      #   @param metadata [Hash{Symbol=>String, Float, Boolean}, nil] Additional metadata associated with the payment. Defaults to empty if not provid
      #
      #   @param minimal_address [Boolean, nil] If true, only zipcode is required when confirm is true; other address fields rem
      #
      #   @param payment_method_id [String, nil] Optional payment method ID to use for this checkout session.
      #
      #   @param product_collection_id [String, nil] Product collection ID for collection-based checkout flow
      #
      #   @param return_url [String, nil] The url to redirect after payment failure or success.
      #
      #   @param session_expires_in_minutes [Integer, nil] The time in minutes from creation until the checkout session expires.
      #
      #   @param short_link [Boolean] If true, returns a shortened checkout URL.
      #
      #   @param show_saved_payment_methods [Boolean] Display saved payment methods of a returning customer False by default
      #
      #   @param subscription_data [Dodopayments::Models::SubscriptionData, nil]
      #
      #   @param tax_id [String, nil] Tax ID for the customer (e.g. VAT number). Requires billing_address with country
    end
  end
end

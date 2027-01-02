# frozen_string_literal: true

module Dodopayments
  module Models
    # @see Dodopayments::Resources::CheckoutSessions#preview
    class CheckoutSessionPreviewParams < Dodopayments::Models::CheckoutSessionRequest
      extend Dodopayments::Internal::Type::RequestParameters::Converter
      include Dodopayments::Internal::Type::RequestParameters

      # @!attribute locale
      #   Shows the translated name, description and unit of the catalog entities in this
      #   locale. The value must be a code from `GET /locales`, for example `fr`. A field
      #   with no translation, an unknown code, or no code shows the base text.
      #
      #   Do not send a text from a localized response back in a create or update request.
      #   The base text then changes to the translated text.
      #
      #   @return [String, nil]
      optional :locale, String

      # @!method initialize(product_cart:, allowed_payment_method_types: nil, billing_address: nil, billing_currency: nil, cancel_url: nil, confirm: nil, custom_fields: nil, customer: nil, customer_business_name: nil, customization: nil, discount_code: nil, discount_codes: nil, feature_flags: nil, force_3ds: nil, mandate_min_amount_inr_paise: nil, metadata: nil, minimal_address: nil, payment_method_id: nil, product_collection_id: nil, return_url: nil, session_expires_in_minutes: nil, short_link: nil, show_saved_payment_methods: nil, subscription_data: nil, tax_id: nil, locale: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::CheckoutSessionPreviewParams} for more details.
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
      #
      #   @param locale [String] Shows the translated name, description and unit of the catalog entities in this
      #
      #   @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end

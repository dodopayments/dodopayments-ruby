# frozen_string_literal: true

module Dodopayments
  module Models
    class CheckoutSessionFlags < Dodopayments::Internal::Type::BaseModel
      # @!attribute allow_currency_selection
      #   if customer is allowed to change currency, set it to true
      #
      #   Default is true
      #
      #   @return [Boolean, nil]
      optional :allow_currency_selection, Dodopayments::Internal::Type::Boolean

      # @!attribute allow_customer_editing_business_name
      #   If true, the customer can supply or edit the business name associated with the
      #   tax id during checkout. Works independently of `allow_customer_editing_tax_id` —
      #   either flag (or `allow_tax_id`) is sufficient to let the customer override the
      #   session's business name. Typically set together with
      #   `allow_customer_editing_tax_id`.
      #
      #   Default is false
      #
      #   @return [Boolean, nil]
      optional :allow_customer_editing_business_name, Dodopayments::Internal::Type::Boolean

      # @!attribute allow_customer_editing_city
      #
      #   @return [Boolean, nil]
      optional :allow_customer_editing_city, Dodopayments::Internal::Type::Boolean

      # @!attribute allow_customer_editing_country
      #
      #   @return [Boolean, nil]
      optional :allow_customer_editing_country, Dodopayments::Internal::Type::Boolean

      # @!attribute allow_customer_editing_email
      #
      #   @return [Boolean, nil]
      optional :allow_customer_editing_email, Dodopayments::Internal::Type::Boolean

      # @!attribute allow_customer_editing_name
      #
      #   @return [Boolean, nil]
      optional :allow_customer_editing_name, Dodopayments::Internal::Type::Boolean

      # @!attribute allow_customer_editing_state
      #
      #   @return [Boolean, nil]
      optional :allow_customer_editing_state, Dodopayments::Internal::Type::Boolean

      # @!attribute allow_customer_editing_street
      #
      #   @return [Boolean, nil]
      optional :allow_customer_editing_street, Dodopayments::Internal::Type::Boolean

      # @!attribute allow_customer_editing_tax_id
      #
      #   @return [Boolean, nil]
      optional :allow_customer_editing_tax_id, Dodopayments::Internal::Type::Boolean

      # @!attribute allow_customer_editing_zipcode
      #
      #   @return [Boolean, nil]
      optional :allow_customer_editing_zipcode, Dodopayments::Internal::Type::Boolean

      # @!attribute allow_discount_code
      #   If the customer is allowed to apply discount code, set it to true.
      #
      #   If this flag is false, the customer cannot change the discount codes. The
      #   discount codes that you give when you create the session still apply.
      #
      #   Default is true
      #
      #   @return [Boolean, nil]
      optional :allow_discount_code, Dodopayments::Internal::Type::Boolean

      # @!attribute allow_editing_addons
      #   If true, the customer can add or remove addons on a subscription product during
      #   checkout.
      #
      #   Default is false
      #
      #   @return [Boolean, nil]
      optional :allow_editing_addons, Dodopayments::Internal::Type::Boolean

      # @!attribute allow_phone_number_collection
      #   If phone number is collected from customer, set it to rue
      #
      #   Default is true
      #
      #   @return [Boolean, nil]
      optional :allow_phone_number_collection, Dodopayments::Internal::Type::Boolean

      # @!attribute allow_tax_id
      #   If the customer is allowed to add tax id, set it to true
      #
      #   Default is true
      #
      #   @return [Boolean, nil]
      optional :allow_tax_id, Dodopayments::Internal::Type::Boolean

      # @!attribute allow_upsell
      #   If false, the customer gets no upsell offers after this purchase.
      #
      #   The offers come from the live upsell funnel of a product in the cart.
      #
      #   Default is true
      #
      #   @return [Boolean, nil]
      optional :allow_upsell, Dodopayments::Internal::Type::Boolean

      # @!attribute always_create_new_customer
      #   Set to true if a new customer object should be created. By default email is used
      #   to find an existing customer to attach the session to
      #
      #   Default is false
      #
      #   @return [Boolean, nil]
      optional :always_create_new_customer, Dodopayments::Internal::Type::Boolean

      # @!attribute redirect_immediately
      #   If true, redirects the customer immediately after payment completion
      #
      #   Default is false
      #
      #   @return [Boolean, nil]
      optional :redirect_immediately, Dodopayments::Internal::Type::Boolean

      # @!attribute require_cardholder_name
      #   If true, the customer must give the name on the card to pay by card. Apple Pay
      #   and Google Pay also collect the payer name, and the payment stores it as the
      #   card holder name. The checkout page enforces this. Other payment methods ignore
      #   it.
      #
      #   Default is false
      #
      #   @return [Boolean, nil]
      optional :require_cardholder_name, Dodopayments::Internal::Type::Boolean

      # @!attribute require_phone_number
      #   If true, the customer must provide a phone number to complete checkout. Requires
      #   `allow_phone_number_collection` to also be true.
      #
      #   Default is false
      #
      #   @return [Boolean, nil]
      optional :require_phone_number, Dodopayments::Internal::Type::Boolean

      # @!attribute require_tax_id
      #   If true, the customer must give a tax id to check out as a business. A tax id is
      #   the GST number in India, or the VAT number in the EU. You must also set
      #   `allow_tax_id` to true.
      #
      #   On the checkout page, this field does not change checkout for a customer who
      #   buys as an individual.
      #
      #   A `confirm: true` request skips the checkout page. The request must contain
      #   `tax_id`.
      #
      #   Default is false
      #
      #   @return [Boolean, nil]
      optional :require_tax_id, Dodopayments::Internal::Type::Boolean

      # @!attribute require_terms_acceptance
      #   If true, the checkout page shows a checkbox for each brand of the purchase with
      #   policy links. Set the links with `PUT /brands/{id}/policies`. The customer must
      #   tick each checkbox before the payment. Dodo records each acceptance with the
      #   payment.
      #
      #   A minimum of one brand of the checkout must have policy links. You cannot use
      #   this flag with `confirm: true`.
      #
      #   Default is false
      #
      #   @return [Boolean, nil]
      optional :require_terms_acceptance, Dodopayments::Internal::Type::Boolean

      # @!attribute single_page
      #   If true, the session uses the single-page checkout flow. The page initializes
      #   the payment at load time and confirms it in place, with no separate payment
      #   page.
      #
      #   If false, the session uses the two-page flow.
      #
      #   If you do not set it, Dodo Payments selects the flow for the session.
      #
      #   @return [Boolean, nil]
      optional :single_page, Dodopayments::Internal::Type::Boolean

      # @!method initialize(allow_currency_selection: nil, allow_customer_editing_business_name: nil, allow_customer_editing_city: nil, allow_customer_editing_country: nil, allow_customer_editing_email: nil, allow_customer_editing_name: nil, allow_customer_editing_state: nil, allow_customer_editing_street: nil, allow_customer_editing_tax_id: nil, allow_customer_editing_zipcode: nil, allow_discount_code: nil, allow_editing_addons: nil, allow_phone_number_collection: nil, allow_tax_id: nil, allow_upsell: nil, always_create_new_customer: nil, redirect_immediately: nil, require_cardholder_name: nil, require_phone_number: nil, require_tax_id: nil, require_terms_acceptance: nil, single_page: nil)
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::CheckoutSessionFlags} for more details.
      #
      #   @param allow_currency_selection [Boolean] if customer is allowed to change currency, set it to true
      #
      #   @param allow_customer_editing_business_name [Boolean] If true, the customer can supply or edit the business name associated
      #
      #   @param allow_customer_editing_city [Boolean]
      #
      #   @param allow_customer_editing_country [Boolean]
      #
      #   @param allow_customer_editing_email [Boolean]
      #
      #   @param allow_customer_editing_name [Boolean]
      #
      #   @param allow_customer_editing_state [Boolean]
      #
      #   @param allow_customer_editing_street [Boolean]
      #
      #   @param allow_customer_editing_tax_id [Boolean]
      #
      #   @param allow_customer_editing_zipcode [Boolean]
      #
      #   @param allow_discount_code [Boolean] If the customer is allowed to apply discount code, set it to true.
      #
      #   @param allow_editing_addons [Boolean] If true, the customer can add or remove addons on a subscription product
      #
      #   @param allow_phone_number_collection [Boolean] If phone number is collected from customer, set it to rue
      #
      #   @param allow_tax_id [Boolean] If the customer is allowed to add tax id, set it to true
      #
      #   @param allow_upsell [Boolean] If false, the customer gets no upsell offers after this purchase.
      #
      #   @param always_create_new_customer [Boolean] Set to true if a new customer object should be created.
      #
      #   @param redirect_immediately [Boolean] If true, redirects the customer immediately after payment completion
      #
      #   @param require_cardholder_name [Boolean] If true, the customer must give the name on the card to pay by card.
      #
      #   @param require_phone_number [Boolean] If true, the customer must provide a phone number to complete checkout.
      #
      #   @param require_tax_id [Boolean] If true, the customer must give a tax id to check out as a business.
      #
      #   @param require_terms_acceptance [Boolean] If true, the checkout page shows a checkbox for each brand of the purchase with
      #
      #   @param single_page [Boolean] If true, the session uses the single-page checkout flow. The page
    end
  end
end

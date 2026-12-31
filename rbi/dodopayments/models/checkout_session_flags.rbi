# typed: strong

module Dodopayments
  module Models
    class CheckoutSessionFlags < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::CheckoutSessionFlags,
            Dodopayments::Internal::AnyHash
          )
        end

      # if customer is allowed to change currency, set it to true
      #
      # Default is true
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :allow_currency_selection

      sig { params(allow_currency_selection: T::Boolean).void }
      attr_writer :allow_currency_selection

      # If true, the customer can supply or edit the business name associated with the
      # tax id during checkout. Works independently of `allow_customer_editing_tax_id` —
      # either flag (or `allow_tax_id`) is sufficient to let the customer override the
      # session's business name. Typically set together with
      # `allow_customer_editing_tax_id`.
      #
      # Default is false
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :allow_customer_editing_business_name

      sig { params(allow_customer_editing_business_name: T::Boolean).void }
      attr_writer :allow_customer_editing_business_name

      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :allow_customer_editing_city

      sig { params(allow_customer_editing_city: T::Boolean).void }
      attr_writer :allow_customer_editing_city

      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :allow_customer_editing_country

      sig { params(allow_customer_editing_country: T::Boolean).void }
      attr_writer :allow_customer_editing_country

      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :allow_customer_editing_email

      sig { params(allow_customer_editing_email: T::Boolean).void }
      attr_writer :allow_customer_editing_email

      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :allow_customer_editing_name

      sig { params(allow_customer_editing_name: T::Boolean).void }
      attr_writer :allow_customer_editing_name

      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :allow_customer_editing_state

      sig { params(allow_customer_editing_state: T::Boolean).void }
      attr_writer :allow_customer_editing_state

      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :allow_customer_editing_street

      sig { params(allow_customer_editing_street: T::Boolean).void }
      attr_writer :allow_customer_editing_street

      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :allow_customer_editing_tax_id

      sig { params(allow_customer_editing_tax_id: T::Boolean).void }
      attr_writer :allow_customer_editing_tax_id

      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :allow_customer_editing_zipcode

      sig { params(allow_customer_editing_zipcode: T::Boolean).void }
      attr_writer :allow_customer_editing_zipcode

      # If the customer is allowed to apply discount code, set it to true.
      #
      # If this flag is false, the customer cannot change the discount codes. The
      # discount codes that you give when you create the session still apply.
      #
      # Default is true
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :allow_discount_code

      sig { params(allow_discount_code: T::Boolean).void }
      attr_writer :allow_discount_code

      # If true, the customer can add or remove addons on a subscription product during
      # checkout.
      #
      # Default is false
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :allow_editing_addons

      sig { params(allow_editing_addons: T::Boolean).void }
      attr_writer :allow_editing_addons

      # If phone number is collected from customer, set it to rue
      #
      # Default is true
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :allow_phone_number_collection

      sig { params(allow_phone_number_collection: T::Boolean).void }
      attr_writer :allow_phone_number_collection

      # If the customer is allowed to add tax id, set it to true
      #
      # Default is true
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :allow_tax_id

      sig { params(allow_tax_id: T::Boolean).void }
      attr_writer :allow_tax_id

      # If false, the customer gets no upsell offers after this purchase.
      #
      # The offers come from the live upsell funnel of a product in the cart.
      #
      # Default is true
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :allow_upsell

      sig { params(allow_upsell: T::Boolean).void }
      attr_writer :allow_upsell

      # Set to true if a new customer object should be created. By default email is used
      # to find an existing customer to attach the session to
      #
      # Default is false
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :always_create_new_customer

      sig { params(always_create_new_customer: T::Boolean).void }
      attr_writer :always_create_new_customer

      # If true, redirects the customer immediately after payment completion
      #
      # Default is false
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :redirect_immediately

      sig { params(redirect_immediately: T::Boolean).void }
      attr_writer :redirect_immediately

      # If true, the customer must give the name on the card to pay by card. Apple Pay
      # and Google Pay also collect the payer name, and the payment stores it as the
      # card holder name. The checkout page enforces this. Other payment methods ignore
      # it.
      #
      # Default is false
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :require_cardholder_name

      sig { params(require_cardholder_name: T::Boolean).void }
      attr_writer :require_cardholder_name

      # If true, the customer must provide a phone number to complete checkout. Requires
      # `allow_phone_number_collection` to also be true.
      #
      # Default is false
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :require_phone_number

      sig { params(require_phone_number: T::Boolean).void }
      attr_writer :require_phone_number

      # If true, the customer must give a tax id to check out as a business. A tax id is
      # the GST number in India, or the VAT number in the EU. You must also set
      # `allow_tax_id` to true.
      #
      # On the checkout page, this field does not change checkout for a customer who
      # buys as an individual.
      #
      # A `confirm: true` request skips the checkout page. The request must contain
      # `tax_id`.
      #
      # Default is false
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :require_tax_id

      sig { params(require_tax_id: T::Boolean).void }
      attr_writer :require_tax_id

      # If true, the checkout page shows a checkbox for each brand of the purchase with
      # policy links. Set the links with `PUT /brands/{id}/policies`. The customer must
      # tick each checkbox before the payment. Dodo records each acceptance with the
      # payment.
      #
      # A minimum of one brand of the checkout must have policy links. You cannot use
      # this flag with `confirm: true`.
      #
      # Default is false
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :require_terms_acceptance

      sig { params(require_terms_acceptance: T::Boolean).void }
      attr_writer :require_terms_acceptance

      # If true, the session uses the single-page checkout flow. The page initializes
      # the payment at load time and confirms it in place, with no separate payment
      # page.
      #
      # If false, the session uses the two-page flow.
      #
      # If you do not set it, Dodo Payments selects the flow for the session.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :single_page

      sig { params(single_page: T::Boolean).void }
      attr_writer :single_page

      sig do
        params(
          allow_currency_selection: T::Boolean,
          allow_customer_editing_business_name: T::Boolean,
          allow_customer_editing_city: T::Boolean,
          allow_customer_editing_country: T::Boolean,
          allow_customer_editing_email: T::Boolean,
          allow_customer_editing_name: T::Boolean,
          allow_customer_editing_state: T::Boolean,
          allow_customer_editing_street: T::Boolean,
          allow_customer_editing_tax_id: T::Boolean,
          allow_customer_editing_zipcode: T::Boolean,
          allow_discount_code: T::Boolean,
          allow_editing_addons: T::Boolean,
          allow_phone_number_collection: T::Boolean,
          allow_tax_id: T::Boolean,
          allow_upsell: T::Boolean,
          always_create_new_customer: T::Boolean,
          redirect_immediately: T::Boolean,
          require_cardholder_name: T::Boolean,
          require_phone_number: T::Boolean,
          require_tax_id: T::Boolean,
          require_terms_acceptance: T::Boolean,
          single_page: T::Boolean
        ).returns(T.attached_class)
      end
      def self.new(
        # if customer is allowed to change currency, set it to true
        #
        # Default is true
        allow_currency_selection: nil,
        # If true, the customer can supply or edit the business name associated with the
        # tax id during checkout. Works independently of `allow_customer_editing_tax_id` —
        # either flag (or `allow_tax_id`) is sufficient to let the customer override the
        # session's business name. Typically set together with
        # `allow_customer_editing_tax_id`.
        #
        # Default is false
        allow_customer_editing_business_name: nil,
        allow_customer_editing_city: nil,
        allow_customer_editing_country: nil,
        allow_customer_editing_email: nil,
        allow_customer_editing_name: nil,
        allow_customer_editing_state: nil,
        allow_customer_editing_street: nil,
        allow_customer_editing_tax_id: nil,
        allow_customer_editing_zipcode: nil,
        # If the customer is allowed to apply discount code, set it to true.
        #
        # If this flag is false, the customer cannot change the discount codes. The
        # discount codes that you give when you create the session still apply.
        #
        # Default is true
        allow_discount_code: nil,
        # If true, the customer can add or remove addons on a subscription product during
        # checkout.
        #
        # Default is false
        allow_editing_addons: nil,
        # If phone number is collected from customer, set it to rue
        #
        # Default is true
        allow_phone_number_collection: nil,
        # If the customer is allowed to add tax id, set it to true
        #
        # Default is true
        allow_tax_id: nil,
        # If false, the customer gets no upsell offers after this purchase.
        #
        # The offers come from the live upsell funnel of a product in the cart.
        #
        # Default is true
        allow_upsell: nil,
        # Set to true if a new customer object should be created. By default email is used
        # to find an existing customer to attach the session to
        #
        # Default is false
        always_create_new_customer: nil,
        # If true, redirects the customer immediately after payment completion
        #
        # Default is false
        redirect_immediately: nil,
        # If true, the customer must give the name on the card to pay by card. Apple Pay
        # and Google Pay also collect the payer name, and the payment stores it as the
        # card holder name. The checkout page enforces this. Other payment methods ignore
        # it.
        #
        # Default is false
        require_cardholder_name: nil,
        # If true, the customer must provide a phone number to complete checkout. Requires
        # `allow_phone_number_collection` to also be true.
        #
        # Default is false
        require_phone_number: nil,
        # If true, the customer must give a tax id to check out as a business. A tax id is
        # the GST number in India, or the VAT number in the EU. You must also set
        # `allow_tax_id` to true.
        #
        # On the checkout page, this field does not change checkout for a customer who
        # buys as an individual.
        #
        # A `confirm: true` request skips the checkout page. The request must contain
        # `tax_id`.
        #
        # Default is false
        require_tax_id: nil,
        # If true, the checkout page shows a checkbox for each brand of the purchase with
        # policy links. Set the links with `PUT /brands/{id}/policies`. The customer must
        # tick each checkbox before the payment. Dodo records each acceptance with the
        # payment.
        #
        # A minimum of one brand of the checkout must have policy links. You cannot use
        # this flag with `confirm: true`.
        #
        # Default is false
        require_terms_acceptance: nil,
        # If true, the session uses the single-page checkout flow. The page initializes
        # the payment at load time and confirms it in place, with no separate payment
        # page.
        #
        # If false, the session uses the two-page flow.
        #
        # If you do not set it, Dodo Payments selects the flow for the session.
        single_page: nil
      )
      end

      sig do
        override.returns(
          {
            allow_currency_selection: T::Boolean,
            allow_customer_editing_business_name: T::Boolean,
            allow_customer_editing_city: T::Boolean,
            allow_customer_editing_country: T::Boolean,
            allow_customer_editing_email: T::Boolean,
            allow_customer_editing_name: T::Boolean,
            allow_customer_editing_state: T::Boolean,
            allow_customer_editing_street: T::Boolean,
            allow_customer_editing_tax_id: T::Boolean,
            allow_customer_editing_zipcode: T::Boolean,
            allow_discount_code: T::Boolean,
            allow_editing_addons: T::Boolean,
            allow_phone_number_collection: T::Boolean,
            allow_tax_id: T::Boolean,
            allow_upsell: T::Boolean,
            always_create_new_customer: T::Boolean,
            redirect_immediately: T::Boolean,
            require_cardholder_name: T::Boolean,
            require_phone_number: T::Boolean,
            require_tax_id: T::Boolean,
            require_terms_acceptance: T::Boolean,
            single_page: T::Boolean
          }
        )
      end
      def to_hash
      end
    end
  end
end

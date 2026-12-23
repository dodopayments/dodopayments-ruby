# typed: strong

module Dodopayments
  module Models
    class CheckoutSessionRequest < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::CheckoutSessionRequest,
            Dodopayments::Internal::AnyHash
          )
        end

      # The products of the checkout. A cart holds at most 20 of them, one-time and
      # subscription products together. An empty cart is valid for the
      # product-collection flow, where the customer chooses the product later.
      sig { returns(T::Array[Dodopayments::ProductItemReq]) }
      attr_accessor :product_cart

      # Customers will never see payment methods that are not in this list. However,
      # adding a method here does not guarantee customers will see it. Availability
      # still depends on other factors (e.g., customer location, merchant settings).
      #
      # Disclaimar: Always provide 'credit' and 'debit' as a fallback. If all payment
      # methods are unavailable, checkout session will fail.
      sig do
        returns(T.nilable(T::Array[Dodopayments::PaymentMethodTypes::OrSymbol]))
      end
      attr_accessor :allowed_payment_method_types

      # Billing address information for the session
      sig { returns(T.nilable(Dodopayments::CheckoutSessionBillingAddress)) }
      attr_reader :billing_address

      sig do
        params(
          billing_address:
            T.nilable(Dodopayments::CheckoutSessionBillingAddress::OrHash)
        ).void
      end
      attr_writer :billing_address

      # The currency to charge the customer in.
      #
      # Adaptive pricing must be enabled for the business. The customer then pays in
      # this currency. If you do not set it, the currency comes from the billing
      # country.
      #
      # If adaptive pricing is disabled, the API discards this field. The currency then
      # comes from the product price, or from the billing country.
      sig { returns(T.nilable(Dodopayments::Currency::OrSymbol)) }
      attr_accessor :billing_currency

      # The URL to redirect the customer if they cancel or go back from the checkout. If
      # not provided, the back button will not be displayed.
      sig { returns(T.nilable(String)) }
      attr_accessor :cancel_url

      # If confirm is true, all the details will be finalized. If required data is
      # missing, an API error is thrown.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :confirm

      sig { params(confirm: T::Boolean).void }
      attr_writer :confirm

      # Custom fields to collect from customer during checkout (max 5 fields)
      sig { returns(T.nilable(T::Array[Dodopayments::CustomField])) }
      attr_accessor :custom_fields

      # Customer details for the session
      sig do
        returns(
          T.nilable(
            T.any(
              Dodopayments::AttachExistingCustomer,
              Dodopayments::NewCustomer
            )
          )
        )
      end
      attr_accessor :customer

      # Optional business / legal name associated with the tax id. When provided
      # together with a valid tax id for a B2B purchase, this name is rendered on the
      # invoice instead of the customer's personal name.
      sig { returns(T.nilable(String)) }
      attr_accessor :customer_business_name

      # Customization for the checkout session page
      sig { returns(T.nilable(Dodopayments::CheckoutSessionCustomization)) }
      attr_reader :customization

      sig do
        params(
          customization: Dodopayments::CheckoutSessionCustomization::OrHash
        ).void
      end
      attr_writer :customization

      # DEPRECATED: Use discount_codes instead. Cannot be used together with
      # discount_codes.
      sig { returns(T.nilable(String)) }
      attr_accessor :discount_code

      # Stacked discount codes to apply, in order. Max 20. Cannot be used together with
      # discount_code.
      sig { returns(T.nilable(T::Array[String])) }
      attr_accessor :discount_codes

      sig { returns(T.nilable(Dodopayments::CheckoutSessionFlags)) }
      attr_reader :feature_flags

      sig do
        params(feature_flags: Dodopayments::CheckoutSessionFlags::OrHash).void
      end
      attr_writer :feature_flags

      # Override merchant default 3DS behaviour for this session
      sig { returns(T.nilable(T::Boolean)) }
      attr_accessor :force_3ds

      # Override the merchant-level mandate floor (in INR paise) for INR e-mandates on
      # Indian-card recurring payments. The mandate amount sent to the processor is
      # `max(this_floor, actual_billing_amount)`, so this is effectively the
      # customer-facing authorization ceiling whenever billing is lower. When unset, the
      # merchant setting applies; when that's also unset, the system default of ₹15,000
      # applies.
      sig { returns(T.nilable(Integer)) }
      attr_accessor :mandate_min_amount_inr_paise

      # Additional metadata associated with the payment. Defaults to empty if not
      # provided.
      sig do
        returns(
          T.nilable(T::Hash[Symbol, Dodopayments::MetadataItem::Variants])
        )
      end
      attr_accessor :metadata

      # If true, only zipcode is required when confirm is true; other address fields
      # remain optional
      #
      # Default is true when the session uses the single-page flow. Otherwise, default
      # is false.
      sig { returns(T.nilable(T::Boolean)) }
      attr_accessor :minimal_address

      # Optional payment method ID to use for this checkout session. Only allowed when
      # `confirm` is true. If provided, existing customer id must also be provided.
      sig { returns(T.nilable(String)) }
      attr_accessor :payment_method_id

      # Product collection ID for collection-based checkout flow
      sig { returns(T.nilable(String)) }
      attr_accessor :product_collection_id

      # The url to redirect after payment failure or success.
      sig { returns(T.nilable(String)) }
      attr_accessor :return_url

      # The time in minutes from creation until the checkout session expires. The
      # minimum is 15 and the maximum is 1440 (24 hours). The default is 1440. Omit this
      # field when `confirm` is true. It does not change the payment deadline. A payment
      # can finish after `checkout_session.expired`. Always treat `payment.succeeded` as
      # proof of payment.
      sig { returns(T.nilable(Integer)) }
      attr_accessor :session_expires_in_minutes

      # If true, returns a shortened checkout URL. Defaults to false if not specified.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :short_link

      sig { params(short_link: T::Boolean).void }
      attr_writer :short_link

      # Display saved payment methods of a returning customer False by default
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :show_saved_payment_methods

      sig { params(show_saved_payment_methods: T::Boolean).void }
      attr_writer :show_saved_payment_methods

      sig { returns(T.nilable(Dodopayments::SubscriptionData)) }
      attr_reader :subscription_data

      sig do
        params(
          subscription_data: T.nilable(Dodopayments::SubscriptionData::OrHash)
        ).void
      end
      attr_writer :subscription_data

      # Tax ID for the customer (e.g. VAT number). Requires billing_address with
      # country.
      sig { returns(T.nilable(String)) }
      attr_accessor :tax_id

      sig do
        params(
          product_cart: T::Array[Dodopayments::ProductItemReq::OrHash],
          allowed_payment_method_types:
            T.nilable(T::Array[Dodopayments::PaymentMethodTypes::OrSymbol]),
          billing_address:
            T.nilable(Dodopayments::CheckoutSessionBillingAddress::OrHash),
          billing_currency: T.nilable(Dodopayments::Currency::OrSymbol),
          cancel_url: T.nilable(String),
          confirm: T::Boolean,
          custom_fields: T.nilable(T::Array[Dodopayments::CustomField::OrHash]),
          customer:
            T.nilable(
              T.any(
                Dodopayments::AttachExistingCustomer::OrHash,
                Dodopayments::NewCustomer::OrHash
              )
            ),
          customer_business_name: T.nilable(String),
          customization: Dodopayments::CheckoutSessionCustomization::OrHash,
          discount_code: T.nilable(String),
          discount_codes: T.nilable(T::Array[String]),
          feature_flags: Dodopayments::CheckoutSessionFlags::OrHash,
          force_3ds: T.nilable(T::Boolean),
          mandate_min_amount_inr_paise: T.nilable(Integer),
          metadata:
            T.nilable(T::Hash[Symbol, Dodopayments::MetadataItem::Variants]),
          minimal_address: T.nilable(T::Boolean),
          payment_method_id: T.nilable(String),
          product_collection_id: T.nilable(String),
          return_url: T.nilable(String),
          session_expires_in_minutes: T.nilable(Integer),
          short_link: T::Boolean,
          show_saved_payment_methods: T::Boolean,
          subscription_data: T.nilable(Dodopayments::SubscriptionData::OrHash),
          tax_id: T.nilable(String)
        ).returns(T.attached_class)
      end
      def self.new(
        # The products of the checkout. A cart holds at most 20 of them, one-time and
        # subscription products together. An empty cart is valid for the
        # product-collection flow, where the customer chooses the product later.
        product_cart:,
        # Customers will never see payment methods that are not in this list. However,
        # adding a method here does not guarantee customers will see it. Availability
        # still depends on other factors (e.g., customer location, merchant settings).
        #
        # Disclaimar: Always provide 'credit' and 'debit' as a fallback. If all payment
        # methods are unavailable, checkout session will fail.
        allowed_payment_method_types: nil,
        # Billing address information for the session
        billing_address: nil,
        # The currency to charge the customer in.
        #
        # Adaptive pricing must be enabled for the business. The customer then pays in
        # this currency. If you do not set it, the currency comes from the billing
        # country.
        #
        # If adaptive pricing is disabled, the API discards this field. The currency then
        # comes from the product price, or from the billing country.
        billing_currency: nil,
        # The URL to redirect the customer if they cancel or go back from the checkout. If
        # not provided, the back button will not be displayed.
        cancel_url: nil,
        # If confirm is true, all the details will be finalized. If required data is
        # missing, an API error is thrown.
        confirm: nil,
        # Custom fields to collect from customer during checkout (max 5 fields)
        custom_fields: nil,
        # Customer details for the session
        customer: nil,
        # Optional business / legal name associated with the tax id. When provided
        # together with a valid tax id for a B2B purchase, this name is rendered on the
        # invoice instead of the customer's personal name.
        customer_business_name: nil,
        # Customization for the checkout session page
        customization: nil,
        # DEPRECATED: Use discount_codes instead. Cannot be used together with
        # discount_codes.
        discount_code: nil,
        # Stacked discount codes to apply, in order. Max 20. Cannot be used together with
        # discount_code.
        discount_codes: nil,
        feature_flags: nil,
        # Override merchant default 3DS behaviour for this session
        force_3ds: nil,
        # Override the merchant-level mandate floor (in INR paise) for INR e-mandates on
        # Indian-card recurring payments. The mandate amount sent to the processor is
        # `max(this_floor, actual_billing_amount)`, so this is effectively the
        # customer-facing authorization ceiling whenever billing is lower. When unset, the
        # merchant setting applies; when that's also unset, the system default of ₹15,000
        # applies.
        mandate_min_amount_inr_paise: nil,
        # Additional metadata associated with the payment. Defaults to empty if not
        # provided.
        metadata: nil,
        # If true, only zipcode is required when confirm is true; other address fields
        # remain optional
        #
        # Default is true when the session uses the single-page flow. Otherwise, default
        # is false.
        minimal_address: nil,
        # Optional payment method ID to use for this checkout session. Only allowed when
        # `confirm` is true. If provided, existing customer id must also be provided.
        payment_method_id: nil,
        # Product collection ID for collection-based checkout flow
        product_collection_id: nil,
        # The url to redirect after payment failure or success.
        return_url: nil,
        # The time in minutes from creation until the checkout session expires. The
        # minimum is 15 and the maximum is 1440 (24 hours). The default is 1440. Omit this
        # field when `confirm` is true. It does not change the payment deadline. A payment
        # can finish after `checkout_session.expired`. Always treat `payment.succeeded` as
        # proof of payment.
        session_expires_in_minutes: nil,
        # If true, returns a shortened checkout URL. Defaults to false if not specified.
        short_link: nil,
        # Display saved payment methods of a returning customer False by default
        show_saved_payment_methods: nil,
        subscription_data: nil,
        # Tax ID for the customer (e.g. VAT number). Requires billing_address with
        # country.
        tax_id: nil
      )
      end

      sig do
        override.returns(
          {
            product_cart: T::Array[Dodopayments::ProductItemReq],
            allowed_payment_method_types:
              T.nilable(T::Array[Dodopayments::PaymentMethodTypes::OrSymbol]),
            billing_address:
              T.nilable(Dodopayments::CheckoutSessionBillingAddress),
            billing_currency: T.nilable(Dodopayments::Currency::OrSymbol),
            cancel_url: T.nilable(String),
            confirm: T::Boolean,
            custom_fields: T.nilable(T::Array[Dodopayments::CustomField]),
            customer:
              T.nilable(
                T.any(
                  Dodopayments::AttachExistingCustomer,
                  Dodopayments::NewCustomer
                )
              ),
            customer_business_name: T.nilable(String),
            customization: Dodopayments::CheckoutSessionCustomization,
            discount_code: T.nilable(String),
            discount_codes: T.nilable(T::Array[String]),
            feature_flags: Dodopayments::CheckoutSessionFlags,
            force_3ds: T.nilable(T::Boolean),
            mandate_min_amount_inr_paise: T.nilable(Integer),
            metadata:
              T.nilable(T::Hash[Symbol, Dodopayments::MetadataItem::Variants]),
            minimal_address: T.nilable(T::Boolean),
            payment_method_id: T.nilable(String),
            product_collection_id: T.nilable(String),
            return_url: T.nilable(String),
            session_expires_in_minutes: T.nilable(Integer),
            short_link: T::Boolean,
            show_saved_payment_methods: T::Boolean,
            subscription_data: T.nilable(Dodopayments::SubscriptionData),
            tax_id: T.nilable(String)
          }
        )
      end
      def to_hash
      end
    end
  end
end

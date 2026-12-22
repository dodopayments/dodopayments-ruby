# frozen_string_literal: true

module Dodopayments
  module Models
    class CheckoutSessionExpiredWebhookEvent < Dodopayments::Internal::Type::BaseModel
      # @!attribute business_id
      #   The business identifier
      #
      #   @return [String]
      required :business_id, String

      # @!attribute data
      #   The webhook payload of a checkout session. It has no phone number and no tax ID.
      #
      #   @return [Dodopayments::Models::CheckoutSessionExpiredWebhookEvent::Data]
      required :data, -> { Dodopayments::CheckoutSessionExpiredWebhookEvent::Data }

      # @!attribute timestamp
      #   The timestamp of when the event occurred
      #
      #   @return [Time]
      required :timestamp, Time

      # @!attribute type
      #   The event type
      #
      #   @return [Symbol, :"checkout_session.expired"]
      required :type, const: :"checkout_session.expired"

      # @!method initialize(business_id:, data:, timestamp:, type: :"checkout_session.expired")
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::CheckoutSessionExpiredWebhookEvent} for more details.
      #
      #   @param business_id [String] The business identifier
      #
      #   @param data [Dodopayments::Models::CheckoutSessionExpiredWebhookEvent::Data] The webhook payload of a checkout session. It has no phone number and no tax ID.
      #
      #   @param timestamp [Time] The timestamp of when the event occurred
      #
      #   @param type [Symbol, :"checkout_session.expired"] The event type

      # @see Dodopayments::Models::CheckoutSessionExpiredWebhookEvent#data
      class Data < Dodopayments::Internal::Type::BaseModel
        # @!attribute billing_address
        #
        #   @return [Dodopayments::Models::CheckoutSessionExpiredWebhookEvent::Data::BillingAddress]
        required :billing_address, -> { Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::BillingAddress }

        # @!attribute checkout_session_id
        #
        #   @return [String]
        required :checkout_session_id, String

        # @!attribute created_at
        #
        #   @return [Time]
        required :created_at, Time

        # @!attribute discount_codes
        #
        #   @return [Array<String>]
        required :discount_codes, Dodopayments::Internal::Type::ArrayOf[String]

        # @!attribute expires_at
        #
        #   @return [Time]
        required :expires_at, Time

        # @!attribute origin
        #   The source of a checkout session.
        #
        #   @return [Symbol, Dodopayments::Models::CheckoutSessionExpiredWebhookEvent::Data::Origin]
        required :origin, enum: -> { Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::Origin }

        # @!attribute product_cart
        #
        #   @return [Array<Dodopayments::Models::CheckoutSessionExpiredWebhookEvent::Data::ProductCart>]
        required :product_cart,
                 -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::ProductCart] }

        # @!attribute session_type
        #
        #   @return [Symbol, Dodopayments::Models::CheckoutSessionExpiredWebhookEvent::Data::SessionType]
        required :session_type, enum: -> { Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::SessionType }

        # @!attribute status
        #   The state of a checkout session for a webhook.
        #
        #   @return [Symbol, Dodopayments::Models::CheckoutSessionExpiredWebhookEvent::Data::Status]
        required :status, enum: -> { Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::Status }

        # @!attribute updated_at
        #
        #   @return [Time]
        required :updated_at, Time

        # @!attribute billing_currency
        #
        #   @return [Symbol, Dodopayments::Models::Currency, nil]
        optional :billing_currency, enum: -> { Dodopayments::Currency }, nil?: true

        # @!attribute customer_email
        #   The email that the buyer entered, else the email that the merchant set.
        #
        #   @return [String, nil]
        optional :customer_email, String, nil?: true

        # @!attribute customer_id
        #
        #   @return [String, nil]
        optional :customer_id, String, nil?: true

        # @!attribute customer_name
        #   The name that the buyer entered, else the name that the merchant set.
        #
        #   @return [String, nil]
        optional :customer_name, String, nil?: true

        # @!attribute metadata
        #
        #   @return [Object, nil]
        optional :metadata, Dodopayments::Internal::Type::Unknown

        # @!attribute payment_id
        #   The payment that decides the outcome of the session: a succeeded payment, else
        #   the newest attempt.
        #
        #   @return [String, nil]
        optional :payment_id, String, nil?: true

        # @!attribute payment_status
        #
        #   @return [Symbol, Dodopayments::Models::IntentStatus, nil]
        optional :payment_status, enum: -> { Dodopayments::IntentStatus }, nil?: true

        # @!method initialize(billing_address:, checkout_session_id:, created_at:, discount_codes:, expires_at:, origin:, product_cart:, session_type:, status:, updated_at:, billing_currency: nil, customer_email: nil, customer_id: nil, customer_name: nil, metadata: nil, payment_id: nil, payment_status: nil)
        #   Some parameter documentations has been truncated, see
        #   {Dodopayments::Models::CheckoutSessionExpiredWebhookEvent::Data} for more
        #   details.
        #
        #   The webhook payload of a checkout session. It has no phone number and no tax ID.
        #
        #   @param billing_address [Dodopayments::Models::CheckoutSessionExpiredWebhookEvent::Data::BillingAddress]
        #
        #   @param checkout_session_id [String]
        #
        #   @param created_at [Time]
        #
        #   @param discount_codes [Array<String>]
        #
        #   @param expires_at [Time]
        #
        #   @param origin [Symbol, Dodopayments::Models::CheckoutSessionExpiredWebhookEvent::Data::Origin] The source of a checkout session.
        #
        #   @param product_cart [Array<Dodopayments::Models::CheckoutSessionExpiredWebhookEvent::Data::ProductCart>]
        #
        #   @param session_type [Symbol, Dodopayments::Models::CheckoutSessionExpiredWebhookEvent::Data::SessionType]
        #
        #   @param status [Symbol, Dodopayments::Models::CheckoutSessionExpiredWebhookEvent::Data::Status] The state of a checkout session for a webhook.
        #
        #   @param updated_at [Time]
        #
        #   @param billing_currency [Symbol, Dodopayments::Models::Currency, nil]
        #
        #   @param customer_email [String, nil] The email that the buyer entered, else the email that the merchant set.
        #
        #   @param customer_id [String, nil]
        #
        #   @param customer_name [String, nil] The name that the buyer entered, else the name that the merchant set.
        #
        #   @param metadata [Object]
        #
        #   @param payment_id [String, nil] The payment that decides the outcome of the session: a succeeded payment, else t
        #
        #   @param payment_status [Symbol, Dodopayments::Models::IntentStatus, nil]

        # @see Dodopayments::Models::CheckoutSessionExpiredWebhookEvent::Data#billing_address
        class BillingAddress < Dodopayments::Internal::Type::BaseModel
          # @!attribute city
          #
          #   @return [String, nil]
          optional :city, String, nil?: true

          # @!attribute country
          #   ISO country code alpha2 variant
          #
          #   @return [Symbol, Dodopayments::Models::CountryCode, nil]
          optional :country, enum: -> { Dodopayments::CountryCode }, nil?: true

          # @!attribute state
          #
          #   @return [String, nil]
          optional :state, String, nil?: true

          # @!attribute street
          #
          #   @return [String, nil]
          optional :street, String, nil?: true

          # @!attribute zipcode
          #
          #   @return [String, nil]
          optional :zipcode, String, nil?: true

          # @!method initialize(city: nil, country: nil, state: nil, street: nil, zipcode: nil)
          #   @param city [String, nil]
          #
          #   @param country [Symbol, Dodopayments::Models::CountryCode, nil] ISO country code alpha2 variant
          #
          #   @param state [String, nil]
          #
          #   @param street [String, nil]
          #
          #   @param zipcode [String, nil]
        end

        # The source of a checkout session.
        #
        # @see Dodopayments::Models::CheckoutSessionExpiredWebhookEvent::Data#origin
        module Origin
          extend Dodopayments::Internal::Type::Enum

          MERCHANT = :merchant
          RECOVERY = :recovery
          DUNNING = :dunning

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        class ProductCart < Dodopayments::Internal::Type::BaseModel
          # @!attribute product_id
          #
          #   @return [String]
          required :product_id, String

          # @!attribute quantity
          #
          #   @return [Integer]
          required :quantity, Integer

          # @!attribute amount
          #   The amount that the merchant set for a pay-what-you-want product.
          #
          #   @return [Integer, nil]
          optional :amount, Integer, nil?: true

          # @!method initialize(product_id:, quantity:, amount: nil)
          #   One product line of a checkout session.
          #
          #   @param product_id [String]
          #
          #   @param quantity [Integer]
          #
          #   @param amount [Integer, nil] The amount that the merchant set for a pay-what-you-want product.
        end

        # @see Dodopayments::Models::CheckoutSessionExpiredWebhookEvent::Data#session_type
        module SessionType
          extend Dodopayments::Internal::Type::Enum

          ONE_TIME = :one_time
          SUBSCRIPTION = :subscription

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # The state of a checkout session for a webhook.
        #
        # @see Dodopayments::Models::CheckoutSessionExpiredWebhookEvent::Data#status
        module Status
          extend Dodopayments::Internal::Type::Enum

          OPEN = :open
          PAID = :paid
          EXPIRED = :expired

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end

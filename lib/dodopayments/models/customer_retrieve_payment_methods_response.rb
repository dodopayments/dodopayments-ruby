# frozen_string_literal: true

module Dodopayments
  module Models
    # @see Dodopayments::Resources::Customers#retrieve_payment_methods
    class CustomerRetrievePaymentMethodsResponse < Dodopayments::Internal::Type::BaseModel
      # @!attribute items
      #
      #   @return [Array<Dodopayments::Models::CustomerRetrievePaymentMethodsResponse::Item>]
      required :items,
               -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::Models::CustomerRetrievePaymentMethodsResponse::Item] }

      # @!method initialize(items:)
      #   @param items [Array<Dodopayments::Models::CustomerRetrievePaymentMethodsResponse::Item>]

      class Item < Dodopayments::Internal::Type::BaseModel
        # @!attribute payment_method
        #
        #   @return [Symbol, Dodopayments::Models::CustomerRetrievePaymentMethodsResponse::Item::PaymentMethod]
        required :payment_method,
                 enum: -> { Dodopayments::Models::CustomerRetrievePaymentMethodsResponse::Item::PaymentMethod }

        # @!attribute payment_method_id
        #
        #   @return [String]
        required :payment_method_id, String

        # @!attribute vault_stored
        #   False for a card that is saved without its card number, only with its mandate
        #   (RBI card-on-file rules for cards issued in India). Renewals and other
        #   merchant-initiated charges can use it. A payment that the customer starts
        #   cannot: the customer must enter the card details again. True for every other
        #   saved payment method.
        #
        #   @return [Boolean]
        required :vault_stored, Dodopayments::Internal::Type::Boolean

        # @!attribute card
        #   The card behind a payment method, as a succeeded payment recorded it.
        #
        #   @return [Dodopayments::Models::CustomerRetrievePaymentMethodsResponse::Item::Card, nil]
        optional :card,
                 -> { Dodopayments::Models::CustomerRetrievePaymentMethodsResponse::Item::Card },
                 nil?: true

        # @!attribute last_used_at
        #
        #   @return [Time, nil]
        optional :last_used_at, Time, nil?: true

        # @!attribute payment_method_type
        #   All supported payment method types.
        #
        #   Used for disabled-payment-methods filtering and validation.
        #
        #   @return [Symbol, Dodopayments::Models::PaymentMethodTypes, nil]
        optional :payment_method_type, enum: -> { Dodopayments::PaymentMethodTypes }, nil?: true

        # @!attribute recurring_enabled
        #
        #   @return [Boolean, nil]
        optional :recurring_enabled, Dodopayments::Internal::Type::Boolean, nil?: true

        # @!method initialize(payment_method:, payment_method_id:, vault_stored:, card: nil, last_used_at: nil, payment_method_type: nil, recurring_enabled: nil)
        #   Some parameter documentations has been truncated, see
        #   {Dodopayments::Models::CustomerRetrievePaymentMethodsResponse::Item} for more
        #   details.
        #
        #   @param payment_method [Symbol, Dodopayments::Models::CustomerRetrievePaymentMethodsResponse::Item::PaymentMethod]
        #
        #   @param payment_method_id [String]
        #
        #   @param vault_stored [Boolean] False for a card that is saved without its card number, only with its mandate (R
        #
        #   @param card [Dodopayments::Models::CustomerRetrievePaymentMethodsResponse::Item::Card, nil] The card behind a payment method, as a succeeded payment recorded it.
        #
        #   @param last_used_at [Time, nil]
        #
        #   @param payment_method_type [Symbol, Dodopayments::Models::PaymentMethodTypes, nil] All supported payment method types.
        #
        #   @param recurring_enabled [Boolean, nil]

        # @see Dodopayments::Models::CustomerRetrievePaymentMethodsResponse::Item#payment_method
        module PaymentMethod
          extend Dodopayments::Internal::Type::Enum

          CARD = :card
          CARD_REDIRECT = :card_redirect
          PAY_LATER = :pay_later
          WALLET = :wallet
          BANK_REDIRECT = :bank_redirect
          BANK_TRANSFER = :bank_transfer
          CRYPTO = :crypto
          BANK_DEBIT = :bank_debit
          REWARD = :reward
          REAL_TIME_PAYMENT = :real_time_payment
          UPI = :upi
          VOUCHER = :voucher
          GIFT_CARD = :gift_card
          OPEN_BANKING = :open_banking
          MOBILE_PAYMENT = :mobile_payment

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see Dodopayments::Models::CustomerRetrievePaymentMethodsResponse::Item#card
        class Card < Dodopayments::Internal::Type::BaseModel
          # @!attribute card_holder_name
          #
          #   @return [String, nil]
          optional :card_holder_name, String, nil?: true

          # @!attribute card_issuing_country
          #   ISO country code alpha2 variant
          #
          #   @return [Symbol, Dodopayments::Models::CountryCode, nil]
          optional :card_issuing_country, enum: -> { Dodopayments::CountryCode }, nil?: true

          # @!attribute card_network
          #
          #   @return [String, nil]
          optional :card_network, String, nil?: true

          # @!attribute card_type
          #
          #   @return [String, nil]
          optional :card_type, String, nil?: true

          # @!attribute expiry_month
          #
          #   @return [String, nil]
          optional :expiry_month, String, nil?: true

          # @!attribute expiry_year
          #
          #   @return [String, nil]
          optional :expiry_year, String, nil?: true

          # @!attribute last4_digits
          #
          #   @return [String, nil]
          optional :last4_digits, String, nil?: true

          # @!method initialize(card_holder_name: nil, card_issuing_country: nil, card_network: nil, card_type: nil, expiry_month: nil, expiry_year: nil, last4_digits: nil)
          #   The card behind a payment method, as a succeeded payment recorded it.
          #
          #   @param card_holder_name [String, nil]
          #
          #   @param card_issuing_country [Symbol, Dodopayments::Models::CountryCode, nil] ISO country code alpha2 variant
          #
          #   @param card_network [String, nil]
          #
          #   @param card_type [String, nil]
          #
          #   @param expiry_month [String, nil]
          #
          #   @param expiry_year [String, nil]
          #
          #   @param last4_digits [String, nil]
        end
      end
    end
  end
end

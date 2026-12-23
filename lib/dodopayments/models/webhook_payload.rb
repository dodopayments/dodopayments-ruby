# frozen_string_literal: true

module Dodopayments
  module Models
    class WebhookPayload < Dodopayments::Internal::Type::BaseModel
      # @!attribute business_id
      #
      #   @return [String]
      required :business_id, String

      # @!attribute data
      #   The latest data at the time of delivery attempt
      #
      #   @return [Dodopayments::Models::WebhookPayload::Data::Payment, Dodopayments::Models::WebhookPayload::Data::Subscription, Dodopayments::Models::WebhookPayload::Data::Refund, Dodopayments::Models::WebhookPayload::Data::Dispute, Dodopayments::Models::WebhookPayload::Data::LicenseKey, Dodopayments::Models::WebhookPayload::Data::Payout, Dodopayments::Models::WebhookPayload::Data::CreditLedgerEntry, Dodopayments::Models::WebhookPayload::Data::CreditBalanceLow, Dodopayments::Models::WebhookPayload::Data::CreditAutoTopUp, Dodopayments::Models::WebhookPayload::Data::AbandonedCheckout, Dodopayments::Models::WebhookPayload::Data::DunningAttempt, Dodopayments::Models::WebhookPayload::Data::EntitlementGrant, Dodopayments::Models::WebhookPayload::Data::Invoice, Dodopayments::Models::WebhookPayload::Data::CheckoutSessionBlocked, Dodopayments::Models::WebhookPayload::Data::CheckoutSession, Dodopayments::Models::WebhookPayload::Data::Customer, Dodopayments::Models::WebhookPayload::Data::Product, Dodopayments::Models::WebhookPayload::Data::Discount]
      required :data, union: -> { Dodopayments::WebhookPayload::Data }

      # @!attribute timestamp
      #   The timestamp of when the event occurred (not necessarily the same of when it
      #   was delivered)
      #
      #   @return [Time]
      required :timestamp, Time

      # @!attribute type
      #   Event types for Dodo events
      #
      #   @return [Symbol, Dodopayments::Models::WebhookEventType]
      required :type, enum: -> { Dodopayments::WebhookEventType }

      # @!method initialize(business_id:, data:, timestamp:, type:)
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::WebhookPayload} for more details.
      #
      #   @param business_id [String]
      #
      #   @param data [Dodopayments::Models::WebhookPayload::Data::Payment, Dodopayments::Models::WebhookPayload::Data::Subscription, Dodopayments::Models::WebhookPayload::Data::Refund, Dodopayments::Models::WebhookPayload::Data::Dispute, Dodopayments::Models::WebhookPayload::Data::LicenseKey, Dodopayments::Models::WebhookPayload::Data::Payout, Dodopayments::Models::WebhookPayload::Data::CreditLedgerEntry, Dodopayments::Models::WebhookPayload::Data::CreditBalanceLow, Dodopayments::Models::WebhookPayload::Data::CreditAutoTopUp, Dodopayments::Models::WebhookPayload::Data::AbandonedCheckout, Dodopayments::Models::WebhookPayload::Data::DunningAttempt, Dodopayments::Models::WebhookPayload::Data::EntitlementGrant, Dodopayments::Models::WebhookPayload::Data::Invoice, Dodopayments::Models::WebhookPayload::Data::CheckoutSessionBlocked, Dodopayments::Models::WebhookPayload::Data::CheckoutSession, Dodopayments::Models::WebhookPayload::Data::Customer, Dodopayments::Models::WebhookPayload::Data::Product, Dodopayments::Models::WebhookPayload::Data::Discount] The latest data at the time of delivery attempt
      #
      #   @param timestamp [Time] The timestamp of when the event occurred (not necessarily the same of when it wa
      #
      #   @param type [Symbol, Dodopayments::Models::WebhookEventType] Event types for Dodo events

      # The latest data at the time of delivery attempt
      #
      # @see Dodopayments::Models::WebhookPayload#data
      module Data
        extend Dodopayments::Internal::Type::Union

        discriminator :payload_type

        variant :Payment, -> { Dodopayments::WebhookPayload::Data::Payment }

        # Response struct representing subscription details
        variant :Subscription, -> { Dodopayments::WebhookPayload::Data::Subscription }

        variant :Refund, -> { Dodopayments::WebhookPayload::Data::Refund }

        variant :Dispute, -> { Dodopayments::WebhookPayload::Data::Dispute }

        variant :LicenseKey, -> { Dodopayments::WebhookPayload::Data::LicenseKey }

        variant :Payout, -> { Dodopayments::WebhookPayload::Data::Payout }

        # Response for a ledger entry
        variant :CreditLedgerEntry, -> { Dodopayments::WebhookPayload::Data::CreditLedgerEntry }

        variant :CreditBalanceLow, -> { Dodopayments::WebhookPayload::Data::CreditBalanceLow }

        variant :CreditAutoTopUp, -> { Dodopayments::WebhookPayload::Data::CreditAutoTopUp }

        variant :AbandonedCheckout, -> { Dodopayments::WebhookPayload::Data::AbandonedCheckout }

        variant :DunningAttempt, -> { Dodopayments::WebhookPayload::Data::DunningAttempt }

        # Detailed view of a single entitlement grant: who it's for, its
        # lifecycle state, and any integration-specific delivery payload.
        variant :EntitlementGrant, -> { Dodopayments::WebhookPayload::Data::EntitlementGrant }

        # An invoice-led invoice. Every read and every `invoice.*` webhook uses this schema.
        variant :Invoice, -> { Dodopayments::WebhookPayload::Data::Invoice }

        variant :CheckoutSessionBlocked, -> { Dodopayments::WebhookPayload::Data::CheckoutSessionBlocked }

        variant :CheckoutSession, -> { Dodopayments::WebhookPayload::Data::CheckoutSession }

        variant :Customer, -> { Dodopayments::WebhookPayload::Data::Customer }

        variant :Product, -> { Dodopayments::WebhookPayload::Data::Product }

        variant :Discount, -> { Dodopayments::WebhookPayload::Data::Discount }

        class Payment < Dodopayments::Models::Payment
          # @!attribute payload_type
          #
          #   @return [Symbol, :Payment]
          required :payload_type, const: :Payment

          # @!method initialize(payload_type: :Payment)
          #   @param payload_type [Symbol, :Payment]
        end

        class Subscription < Dodopayments::Models::Subscription
          # @!attribute payload_type
          #
          #   @return [Symbol, :Subscription]
          required :payload_type, const: :Subscription

          # @!attribute past_due_ends_at
          #   Time when the grace period ends. The subscription moves to `on_hold` or to
          #   `cancelled` at this time.
          #
          #   Read in the same query as the rest of the payload, so it always comes from the
          #   row snapshot that produced `status`. It is set whenever the subscription sits in
          #   a window at that moment. A delayed event of another type therefore carries the
          #   deadline too, next to a `past_due` status.
          #
          #   @return [Time, nil]
          optional :past_due_ends_at, Time, nil?: true

          # @!attribute payment_id
          #   Identifier of the payment that caused this event. It is set only for
          #   `subscription.renewed`. It is null for all other subscription events.
          #
          #   @return [String, nil]
          optional :payment_id, String, nil?: true

          # @!method initialize(past_due_ends_at: nil, payment_id: nil, payload_type: :Subscription)
          #   Some parameter documentations has been truncated, see
          #   {Dodopayments::Models::WebhookPayload::Data::Subscription} for more details.
          #
          #   Response struct representing subscription details
          #
          #   @param past_due_ends_at [Time, nil] Time when the grace period ends. The subscription moves to `on_hold` or
          #
          #   @param payment_id [String, nil] Identifier of the payment that caused this event.
          #
          #   @param payload_type [Symbol, :Subscription]
        end

        class Refund < Dodopayments::Models::Refund
          # @!attribute payload_type
          #
          #   @return [Symbol, :Refund]
          required :payload_type, const: :Refund

          # @!method initialize(payload_type: :Refund)
          #   @param payload_type [Symbol, :Refund]
        end

        class Dispute < Dodopayments::Models::GetDispute
          # @!attribute payload_type
          #
          #   @return [Symbol, :Dispute]
          required :payload_type, const: :Dispute

          # @!method initialize(payload_type: :Dispute)
          #   @param payload_type [Symbol, :Dispute]
        end

        class LicenseKey < Dodopayments::Models::LicenseKey
          # @!attribute payload_type
          #
          #   @return [Symbol, :LicenseKey]
          required :payload_type, const: :LicenseKey

          # @!method initialize(payload_type: :LicenseKey)
          #   @param payload_type [Symbol, :LicenseKey]
        end

        class Payout < Dodopayments::Internal::Type::BaseModel
          # @!attribute amount
          #   The total amount of the payout.
          #
          #   @return [Integer]
          required :amount, Integer

          # @!attribute business_id
          #   The unique identifier of the business associated with the payout.
          #
          #   @return [String]
          required :business_id, String

          # @!attribute chargebacks
          #   @deprecated Use the v3 payout breakup endpoints instead. Will be removed in a future
          #   release.
          #
          #   The total value of chargebacks associated with the payout.
          #
          #   @return [Integer]
          required :chargebacks, Integer

          # @!attribute created_at
          #   The timestamp when the payout was created, in UTC.
          #
          #   @return [Time]
          required :created_at, Time

          # @!attribute currency
          #   The currency of the payout, represented as an ISO 4217 currency code.
          #
          #   @return [Symbol, Dodopayments::Models::Currency]
          required :currency, enum: -> { Dodopayments::Currency }

          # @!attribute fee
          #   The fee charged for processing the payout.
          #
          #   @return [Integer]
          required :fee, Integer

          # @!attribute payload_type
          #
          #   @return [Symbol, :Payout]
          required :payload_type, const: :Payout

          # @!attribute payment_method
          #   The payment method used for the payout (e.g., bank transfer, card, etc.).
          #
          #   @return [String]
          required :payment_method, String

          # @!attribute payout_id
          #   The unique identifier of the payout.
          #
          #   @return [String]
          required :payout_id, String

          # @!attribute refunds
          #   @deprecated Use the v3 payout breakup endpoints instead. Will be removed in a future
          #   release.
          #
          #   The total value of refunds associated with the payout.
          #
          #   @return [Integer]
          required :refunds, Integer

          # @!attribute status
          #   The current status of the payout.
          #
          #   @return [Symbol, Dodopayments::Models::WebhookPayload::Data::Payout::Status]
          required :status, enum: -> { Dodopayments::WebhookPayload::Data::Payout::Status }

          # @!attribute tax
          #   @deprecated Use the v3 payout breakup endpoints instead. Will be removed in a future
          #   release.
          #
          #   The tax applied to the payout.
          #
          #   @return [Integer]
          required :tax, Integer

          # @!attribute updated_at
          #   The timestamp when the payout was last updated, in UTC.
          #
          #   @return [Time]
          required :updated_at, Time

          # @!attribute name
          #   The name of the payout recipient or purpose.
          #
          #   @return [String, nil]
          optional :name, String, nil?: true

          # @!attribute payout_document_url
          #   The URL of the document associated with the payout.
          #
          #   @return [String, nil]
          optional :payout_document_url, String, nil?: true

          # @!attribute remarks
          #   Any additional remarks or notes associated with the payout.
          #
          #   @return [String, nil]
          optional :remarks, String, nil?: true

          # @!method initialize(amount:, business_id:, chargebacks:, created_at:, currency:, fee:, payment_method:, payout_id:, refunds:, status:, tax:, updated_at:, name: nil, payout_document_url: nil, remarks: nil, payload_type: :Payout)
          #   @param amount [Integer] The total amount of the payout.
          #
          #   @param business_id [String] The unique identifier of the business associated with the payout.
          #
          #   @param chargebacks [Integer] The total value of chargebacks associated with the payout.
          #
          #   @param created_at [Time] The timestamp when the payout was created, in UTC.
          #
          #   @param currency [Symbol, Dodopayments::Models::Currency] The currency of the payout, represented as an ISO 4217 currency code.
          #
          #   @param fee [Integer] The fee charged for processing the payout.
          #
          #   @param payment_method [String] The payment method used for the payout (e.g., bank transfer, card, etc.).
          #
          #   @param payout_id [String] The unique identifier of the payout.
          #
          #   @param refunds [Integer] The total value of refunds associated with the payout.
          #
          #   @param status [Symbol, Dodopayments::Models::WebhookPayload::Data::Payout::Status] The current status of the payout.
          #
          #   @param tax [Integer] The tax applied to the payout.
          #
          #   @param updated_at [Time] The timestamp when the payout was last updated, in UTC.
          #
          #   @param name [String, nil] The name of the payout recipient or purpose.
          #
          #   @param payout_document_url [String, nil] The URL of the document associated with the payout.
          #
          #   @param remarks [String, nil] Any additional remarks or notes associated with the payout.
          #
          #   @param payload_type [Symbol, :Payout]

          # The current status of the payout.
          #
          # @see Dodopayments::Models::WebhookPayload::Data::Payout#status
          module Status
            extend Dodopayments::Internal::Type::Enum

            NOT_INITIATED = :not_initiated
            IN_PROGRESS = :in_progress
            ON_HOLD = :on_hold
            FAILED = :failed
            SUCCESS = :success

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class CreditLedgerEntry < Dodopayments::Models::CreditEntitlements::CreditLedgerEntry
          # @!attribute payload_type
          #
          #   @return [Symbol, :CreditLedgerEntry]
          required :payload_type, const: :CreditLedgerEntry

          # @!method initialize(payload_type: :CreditLedgerEntry)
          #   Response for a ledger entry
          #
          #   @param payload_type [Symbol, :CreditLedgerEntry]
        end

        class CreditBalanceLow < Dodopayments::Internal::Type::BaseModel
          # @!attribute available_balance
          #
          #   @return [String]
          required :available_balance, String

          # @!attribute brand_id
          #   Brand id this credit entitlement belongs to
          #
          #   @return [String]
          required :brand_id, String

          # @!attribute credit_entitlement_id
          #
          #   @return [String]
          required :credit_entitlement_id, String

          # @!attribute credit_entitlement_name
          #
          #   @return [String]
          required :credit_entitlement_name, String

          # @!attribute customer_id
          #
          #   @return [String]
          required :customer_id, String

          # @!attribute payload_type
          #
          #   @return [Symbol, :CreditBalanceLow]
          required :payload_type, const: :CreditBalanceLow

          # @!attribute subscription_credits_amount
          #
          #   @return [String]
          required :subscription_credits_amount, String

          # @!attribute subscription_id
          #
          #   @return [String]
          required :subscription_id, String

          # @!attribute threshold_amount
          #
          #   @return [String]
          required :threshold_amount, String

          # @!attribute threshold_percent
          #
          #   @return [Integer]
          required :threshold_percent, Integer

          # @!method initialize(available_balance:, brand_id:, credit_entitlement_id:, credit_entitlement_name:, customer_id:, subscription_credits_amount:, subscription_id:, threshold_amount:, threshold_percent:, payload_type: :CreditBalanceLow)
          #   @param available_balance [String]
          #
          #   @param brand_id [String] Brand id this credit entitlement belongs to
          #
          #   @param credit_entitlement_id [String]
          #
          #   @param credit_entitlement_name [String]
          #
          #   @param customer_id [String]
          #
          #   @param subscription_credits_amount [String]
          #
          #   @param subscription_id [String]
          #
          #   @param threshold_amount [String]
          #
          #   @param threshold_percent [Integer]
          #
          #   @param payload_type [Symbol, :CreditBalanceLow]
        end

        class CreditAutoTopUp < Dodopayments::Internal::Type::BaseModel
          # @!attribute brand_id
          #   Brand id of the subscription
          #
          #   @return [String]
          required :brand_id, String

          # @!attribute credit_entitlement_id
          #
          #   @return [String]
          required :credit_entitlement_id, String

          # @!attribute credit_entitlement_name
          #
          #   @return [String]
          required :credit_entitlement_name, String

          # @!attribute customer_id
          #
          #   @return [String]
          required :customer_id, String

          # @!attribute payload_type
          #
          #   @return [Symbol, :CreditAutoTopUp]
          required :payload_type, const: :CreditAutoTopUp

          # @!attribute subscription_id
          #
          #   @return [String]
          required :subscription_id, String

          # @!attribute amount
          #   The charged amount in minor units of `currency`.
          #
          #   @return [Integer, nil]
          optional :amount, Integer, nil?: true

          # @!attribute credits
          #   The credits of the refill. Null when no charge was written.
          #
          #   @return [String, nil]
          optional :credits, String, nil?: true

          # @!attribute currency
          #
          #   @return [Symbol, Dodopayments::Models::Currency, nil]
          optional :currency, enum: -> { Dodopayments::Currency }, nil?: true

          # @!attribute failure_reason
          #   The reason of the processor for a failed charge.
          #
          #   @return [String, nil]
          optional :failure_reason, String, nil?: true

          # @!attribute invoice_id
          #
          #   @return [String, nil]
          optional :invoice_id, String, nil?: true

          # @!attribute payment_id
          #
          #   @return [String, nil]
          optional :payment_id, String, nil?: true

          # @!method initialize(brand_id:, credit_entitlement_id:, credit_entitlement_name:, customer_id:, subscription_id:, amount: nil, credits: nil, currency: nil, failure_reason: nil, invoice_id: nil, payment_id: nil, payload_type: :CreditAutoTopUp)
          #   @param brand_id [String] Brand id of the subscription
          #
          #   @param credit_entitlement_id [String]
          #
          #   @param credit_entitlement_name [String]
          #
          #   @param customer_id [String]
          #
          #   @param subscription_id [String]
          #
          #   @param amount [Integer, nil] The charged amount in minor units of `currency`.
          #
          #   @param credits [String, nil] The credits of the refill. Null when no charge was written.
          #
          #   @param currency [Symbol, Dodopayments::Models::Currency, nil]
          #
          #   @param failure_reason [String, nil] The reason of the processor for a failed charge.
          #
          #   @param invoice_id [String, nil]
          #
          #   @param payment_id [String, nil]
          #
          #   @param payload_type [Symbol, :CreditAutoTopUp]
        end

        class AbandonedCheckout < Dodopayments::Internal::Type::BaseModel
          # @!attribute abandoned_at
          #
          #   @return [Time]
          required :abandoned_at, Time

          # @!attribute abandonment_reason
          #
          #   @return [Symbol, Dodopayments::Models::WebhookPayload::Data::AbandonedCheckout::AbandonmentReason]
          required :abandonment_reason,
                   enum: -> { Dodopayments::WebhookPayload::Data::AbandonedCheckout::AbandonmentReason }

          # @!attribute brand_id
          #   Brand id this abandoned checkout belongs to
          #
          #   @return [String]
          required :brand_id, String

          # @!attribute customer_id
          #
          #   @return [String]
          required :customer_id, String

          # @!attribute payload_type
          #
          #   @return [Symbol, :AbandonedCheckout]
          required :payload_type, const: :AbandonedCheckout

          # @!attribute payment_id
          #
          #   @return [String]
          required :payment_id, String

          # @!attribute status
          #
          #   @return [Symbol, Dodopayments::Models::WebhookPayload::Data::AbandonedCheckout::Status]
          required :status, enum: -> { Dodopayments::WebhookPayload::Data::AbandonedCheckout::Status }

          # @!attribute recovered_payment_id
          #
          #   @return [String, nil]
          optional :recovered_payment_id, String, nil?: true

          # @!method initialize(abandoned_at:, abandonment_reason:, brand_id:, customer_id:, payment_id:, status:, recovered_payment_id: nil, payload_type: :AbandonedCheckout)
          #   @param abandoned_at [Time]
          #
          #   @param abandonment_reason [Symbol, Dodopayments::Models::WebhookPayload::Data::AbandonedCheckout::AbandonmentReason]
          #
          #   @param brand_id [String] Brand id this abandoned checkout belongs to
          #
          #   @param customer_id [String]
          #
          #   @param payment_id [String]
          #
          #   @param status [Symbol, Dodopayments::Models::WebhookPayload::Data::AbandonedCheckout::Status]
          #
          #   @param recovered_payment_id [String, nil]
          #
          #   @param payload_type [Symbol, :AbandonedCheckout]

          # @see Dodopayments::Models::WebhookPayload::Data::AbandonedCheckout#abandonment_reason
          module AbandonmentReason
            extend Dodopayments::Internal::Type::Enum

            PAYMENT_FAILED = :payment_failed
            CHECKOUT_INCOMPLETE = :checkout_incomplete

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Dodopayments::Models::WebhookPayload::Data::AbandonedCheckout#status
          module Status
            extend Dodopayments::Internal::Type::Enum

            ABANDONED = :abandoned
            RECOVERING = :recovering
            RECOVERED = :recovered
            EXHAUSTED = :exhausted
            OPTED_OUT = :opted_out

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class DunningAttempt < Dodopayments::Internal::Type::BaseModel
          # @!attribute brand_id
          #   Brand id this dunning attempt belongs to
          #
          #   @return [String]
          required :brand_id, String

          # @!attribute created_at
          #
          #   @return [Time]
          required :created_at, Time

          # @!attribute customer_id
          #
          #   @return [String]
          required :customer_id, String

          # @!attribute payload_type
          #
          #   @return [Symbol, :DunningAttempt]
          required :payload_type, const: :DunningAttempt

          # @!attribute status
          #
          #   @return [Symbol, Dodopayments::Models::WebhookPayload::Data::DunningAttempt::Status]
          required :status, enum: -> { Dodopayments::WebhookPayload::Data::DunningAttempt::Status }

          # @!attribute subscription_id
          #
          #   @return [String]
          required :subscription_id, String

          # @!attribute trigger_state
          #
          #   @return [Symbol, Dodopayments::Models::WebhookPayload::Data::DunningAttempt::TriggerState]
          required :trigger_state, enum: -> { Dodopayments::WebhookPayload::Data::DunningAttempt::TriggerState }

          # @!attribute payment_id
          #
          #   @return [String, nil]
          optional :payment_id, String, nil?: true

          # @!method initialize(brand_id:, created_at:, customer_id:, status:, subscription_id:, trigger_state:, payment_id: nil, payload_type: :DunningAttempt)
          #   @param brand_id [String] Brand id this dunning attempt belongs to
          #
          #   @param created_at [Time]
          #
          #   @param customer_id [String]
          #
          #   @param status [Symbol, Dodopayments::Models::WebhookPayload::Data::DunningAttempt::Status]
          #
          #   @param subscription_id [String]
          #
          #   @param trigger_state [Symbol, Dodopayments::Models::WebhookPayload::Data::DunningAttempt::TriggerState]
          #
          #   @param payment_id [String, nil]
          #
          #   @param payload_type [Symbol, :DunningAttempt]

          # @see Dodopayments::Models::WebhookPayload::Data::DunningAttempt#status
          module Status
            extend Dodopayments::Internal::Type::Enum

            RECOVERING = :recovering
            RECOVERED = :recovered
            EXHAUSTED = :exhausted

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Dodopayments::Models::WebhookPayload::Data::DunningAttempt#trigger_state
          module TriggerState
            extend Dodopayments::Internal::Type::Enum

            ON_HOLD = :on_hold
            CANCELLED = :cancelled
            PAST_DUE = :past_due

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class EntitlementGrant < Dodopayments::Models::Entitlements::EntitlementGrant
          # @!attribute payload_type
          #
          #   @return [Symbol, :EntitlementGrant]
          required :payload_type, const: :EntitlementGrant

          # @!method initialize(payload_type: :EntitlementGrant)
          #   Detailed view of a single entitlement grant: who it's for, its lifecycle state,
          #   and any integration-specific delivery payload.
          #
          #   @param payload_type [Symbol, :EntitlementGrant]
        end

        class Invoice < Dodopayments::Models::Invoice
          # @!attribute payload_type
          #
          #   @return [Symbol, :Invoice]
          required :payload_type, const: :Invoice

          # @!method initialize(payload_type: :Invoice)
          #   An invoice-led invoice. Every read and every `invoice.*` webhook uses this
          #   schema.
          #
          #   @param payload_type [Symbol, :Invoice]
        end

        class CheckoutSessionBlocked < Dodopayments::Internal::Type::BaseModel
          # @!attribute checkout_session_id
          #
          #   @return [String]
          required :checkout_session_id, String

          # @!attribute message
          #   The reason that the checkout cannot start a live payment.
          #
          #   @return [String]
          required :message, String

          # @!attribute payload_type
          #
          #   @return [Symbol, :CheckoutSessionBlocked]
          required :payload_type, const: :CheckoutSessionBlocked

          # @!attribute domain
          #   The origin host that the session has when Dodo Payments sends the webhook. When
          #   the host of `return_url` is the reason, it is that host, and `message` tells
          #   this. Null when the checkout has no host, or has a host of Dodo Payments, a host
          #   of a site for links (for example `l.instagram.com`) or a private address. After
          #   the refusal, a page load from a different site can set the host, if the session
          #   had no host or a host of Dodo Payments.
          #
          #   @return [String, nil]
          optional :domain, String, nil?: true

          # @!method initialize(checkout_session_id:, message:, domain: nil, payload_type: :CheckoutSessionBlocked)
          #   Some parameter documentations has been truncated, see
          #   {Dodopayments::Models::WebhookPayload::Data::CheckoutSessionBlocked} for more
          #   details.
          #
          #   @param checkout_session_id [String]
          #
          #   @param message [String] The reason that the checkout cannot start a live payment.
          #
          #   @param domain [String, nil] The origin host that the session has when Dodo Payments sends the webhook. When
          #
          #   @param payload_type [Symbol, :CheckoutSessionBlocked]
        end

        class CheckoutSession < Dodopayments::Internal::Type::BaseModel
          # @!attribute billing_address
          #
          #   @return [Dodopayments::Models::WebhookPayload::Data::CheckoutSession::BillingAddress]
          required :billing_address, -> { Dodopayments::WebhookPayload::Data::CheckoutSession::BillingAddress }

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
          #   @return [Symbol, Dodopayments::Models::WebhookPayload::Data::CheckoutSession::Origin]
          required :origin, enum: -> { Dodopayments::WebhookPayload::Data::CheckoutSession::Origin }

          # @!attribute payload_type
          #
          #   @return [Symbol, :CheckoutSession]
          required :payload_type, const: :CheckoutSession

          # @!attribute product_cart
          #
          #   @return [Array<Dodopayments::Models::WebhookPayload::Data::CheckoutSession::ProductCart>]
          required :product_cart,
                   -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::WebhookPayload::Data::CheckoutSession::ProductCart] }

          # @!attribute session_type
          #
          #   @return [Symbol, Dodopayments::Models::WebhookPayload::Data::CheckoutSession::SessionType]
          required :session_type, enum: -> { Dodopayments::WebhookPayload::Data::CheckoutSession::SessionType }

          # @!attribute status
          #   The state of a checkout session for a webhook.
          #
          #   @return [Symbol, Dodopayments::Models::WebhookPayload::Data::CheckoutSession::Status]
          required :status, enum: -> { Dodopayments::WebhookPayload::Data::CheckoutSession::Status }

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

          # @!method initialize(billing_address:, checkout_session_id:, created_at:, discount_codes:, expires_at:, origin:, product_cart:, session_type:, status:, updated_at:, billing_currency: nil, customer_email: nil, customer_id: nil, customer_name: nil, metadata: nil, payment_id: nil, payment_status: nil, payload_type: :CheckoutSession)
          #   Some parameter documentations has been truncated, see
          #   {Dodopayments::Models::WebhookPayload::Data::CheckoutSession} for more details.
          #
          #   @param billing_address [Dodopayments::Models::WebhookPayload::Data::CheckoutSession::BillingAddress]
          #
          #   @param checkout_session_id [String]
          #
          #   @param created_at [Time]
          #
          #   @param discount_codes [Array<String>]
          #
          #   @param expires_at [Time]
          #
          #   @param origin [Symbol, Dodopayments::Models::WebhookPayload::Data::CheckoutSession::Origin] The source of a checkout session.
          #
          #   @param product_cart [Array<Dodopayments::Models::WebhookPayload::Data::CheckoutSession::ProductCart>]
          #
          #   @param session_type [Symbol, Dodopayments::Models::WebhookPayload::Data::CheckoutSession::SessionType]
          #
          #   @param status [Symbol, Dodopayments::Models::WebhookPayload::Data::CheckoutSession::Status] The state of a checkout session for a webhook.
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
          #
          #   @param payload_type [Symbol, :CheckoutSession]

          # @see Dodopayments::Models::WebhookPayload::Data::CheckoutSession#billing_address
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
          # @see Dodopayments::Models::WebhookPayload::Data::CheckoutSession#origin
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

          # @see Dodopayments::Models::WebhookPayload::Data::CheckoutSession#session_type
          module SessionType
            extend Dodopayments::Internal::Type::Enum

            ONE_TIME = :one_time
            SUBSCRIPTION = :subscription

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # The state of a checkout session for a webhook.
          #
          # @see Dodopayments::Models::WebhookPayload::Data::CheckoutSession#status
          module Status
            extend Dodopayments::Internal::Type::Enum

            OPEN = :open
            PAID = :paid
            EXPIRED = :expired

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class Customer < Dodopayments::Models::Customer
          # @!attribute payload_type
          #
          #   @return [Symbol, :Customer]
          required :payload_type, const: :Customer

          # @!method initialize(payload_type: :Customer)
          #   @param payload_type [Symbol, :Customer]
        end

        class Product < Dodopayments::Models::Product
          # @!attribute is_archived
          #   `true` when the merchant archived the product.
          #
          #   @return [Boolean]
          required :is_archived, Dodopayments::Internal::Type::Boolean

          # @!attribute payload_type
          #
          #   @return [Symbol, :Product]
          required :payload_type, const: :Product

          # @!method initialize(is_archived:, payload_type: :Product)
          #   @param is_archived [Boolean] `true` when the merchant archived the product.
          #
          #   @param payload_type [Symbol, :Product]
        end

        class Discount < Dodopayments::Models::Discount
          # @!attribute payload_type
          #
          #   @return [Symbol, :Discount]
          required :payload_type, const: :Discount

          # @!attribute deleted_at
          #   The time when the merchant deleted the discount. Null for a live discount.
          #
          #   @return [Time, nil]
          optional :deleted_at, Time, nil?: true

          # @!method initialize(deleted_at: nil, payload_type: :Discount)
          #   @param deleted_at [Time, nil] The time when the merchant deleted the discount. Null for a live discount.
          #
          #   @param payload_type [Symbol, :Discount]
        end

        # @!method self.variants
        #   @return [Array(Dodopayments::Models::WebhookPayload::Data::Payment, Dodopayments::Models::WebhookPayload::Data::Subscription, Dodopayments::Models::WebhookPayload::Data::Refund, Dodopayments::Models::WebhookPayload::Data::Dispute, Dodopayments::Models::WebhookPayload::Data::LicenseKey, Dodopayments::Models::WebhookPayload::Data::Payout, Dodopayments::Models::WebhookPayload::Data::CreditLedgerEntry, Dodopayments::Models::WebhookPayload::Data::CreditBalanceLow, Dodopayments::Models::WebhookPayload::Data::CreditAutoTopUp, Dodopayments::Models::WebhookPayload::Data::AbandonedCheckout, Dodopayments::Models::WebhookPayload::Data::DunningAttempt, Dodopayments::Models::WebhookPayload::Data::EntitlementGrant, Dodopayments::Models::WebhookPayload::Data::Invoice, Dodopayments::Models::WebhookPayload::Data::CheckoutSessionBlocked, Dodopayments::Models::WebhookPayload::Data::CheckoutSession, Dodopayments::Models::WebhookPayload::Data::Customer, Dodopayments::Models::WebhookPayload::Data::Product, Dodopayments::Models::WebhookPayload::Data::Discount)]
      end
    end
  end
end

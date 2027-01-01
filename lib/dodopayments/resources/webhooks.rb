# frozen_string_literal: true

module Dodopayments
  module Resources
    class Webhooks
      # @return [Dodopayments::Resources::Webhooks::Headers]
      attr_reader :headers

      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::WebhookCreateParams} for more details.
      #
      # Create a new webhook
      #
      # @overload create(url:, description: nil, disabled: nil, filter_types: nil, headers: nil, idempotency_key: nil, metadata: nil, rate_limit: nil, request_options: {})
      #
      # @param url [String] Url of the webhook
      #
      # @param description [String, nil]
      #
      # @param disabled [Boolean, nil] Create the webhook in a disabled state.
      #
      # @param filter_types [Array<Symbol, Dodopayments::Models::WebhookEventType>] Filter events to the webhook.
      #
      # @param headers [Hash{Symbol=>String}, nil] Custom headers to be passed
      #
      # @param idempotency_key [String, nil] The request's idempotency key
      #
      # @param metadata [Hash{Symbol=>String}, nil] Metadata to be passed to the webhook
      #
      # @param rate_limit [Integer, nil]
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::WebhookDetails]
      #
      # @see Dodopayments::Models::WebhookCreateParams
      def create(params)
        parsed, options = Dodopayments::WebhookCreateParams.dump_request(params)
        @client.request(
          method: :post,
          path: "webhooks",
          body: parsed,
          model: Dodopayments::WebhookDetails,
          options: options
        )
      end

      # Get a webhook by id
      #
      # @overload retrieve(webhook_id, request_options: {})
      #
      # @param webhook_id [String] Webhook ID
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::WebhookDetails]
      #
      # @see Dodopayments::Models::WebhookRetrieveParams
      def retrieve(webhook_id, params = {})
        @client.request(
          method: :get,
          path: ["webhooks/%1$s", webhook_id],
          model: Dodopayments::WebhookDetails,
          options: params[:request_options]
        )
      end

      # Some parameter documentations has been truncated, see
      # {Dodopayments::Models::WebhookUpdateParams} for more details.
      #
      # Patch a webhook by id
      #
      # @overload update(webhook_id, description: nil, disabled: nil, filter_types: nil, metadata: nil, rate_limit: nil, url: nil, request_options: {})
      #
      # @param webhook_id [String] Webhook ID
      #
      # @param description [String, nil] Description of the webhook
      #
      # @param disabled [Boolean, nil] To Disable the endpoint, set it to true.
      #
      # @param filter_types [Array<Symbol, Dodopayments::Models::WebhookEventType>, nil] Filter events to the endpoint.
      #
      # @param metadata [Hash{Symbol=>String}, nil] Metadata
      #
      # @param rate_limit [Integer, nil] Rate limit
      #
      # @param url [String, nil] Url endpoint
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::WebhookDetails]
      #
      # @see Dodopayments::Models::WebhookUpdateParams
      def update(webhook_id, params = {})
        parsed, options = Dodopayments::WebhookUpdateParams.dump_request(params)
        @client.request(
          method: :patch,
          path: ["webhooks/%1$s", webhook_id],
          body: parsed,
          model: Dodopayments::WebhookDetails,
          options: options
        )
      end

      # List all webhooks
      #
      # @overload list(iterator: nil, limit: nil, request_options: {})
      #
      # @param iterator [String, nil] The iterator returned from a prior invocation
      #
      # @param limit [Integer, nil] Limit the number of returned items
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Internal::CursorPagePagination<Dodopayments::Models::WebhookDetails>]
      #
      # @see Dodopayments::Models::WebhookListParams
      def list(params = {})
        parsed, options = Dodopayments::WebhookListParams.dump_request(params)
        query = Dodopayments::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "webhooks",
          query: query,
          page: Dodopayments::Internal::CursorPagePagination,
          model: Dodopayments::WebhookDetails,
          options: options
        )
      end

      # Delete a webhook by id
      #
      # @overload delete(webhook_id, request_options: {})
      #
      # @param webhook_id [String] Webhook ID
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [nil]
      #
      # @see Dodopayments::Models::WebhookDeleteParams
      def delete(webhook_id, params = {})
        @client.request(
          method: :delete,
          path: ["webhooks/%1$s", webhook_id],
          model: NilClass,
          options: params[:request_options]
        )
      end

      # Get webhook secret by id
      #
      # @overload retrieve_secret(webhook_id, request_options: {})
      #
      # @param webhook_id [String] Webhook ID
      #
      # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Dodopayments::Models::WebhookRetrieveSecretResponse]
      #
      # @see Dodopayments::Models::WebhookRetrieveSecretParams
      def retrieve_secret(webhook_id, params = {})
        @client.request(
          method: :get,
          path: ["webhooks/%1$s/secret", webhook_id],
          model: Dodopayments::Models::WebhookRetrieveSecretResponse,
          options: params[:request_options]
        )
      end

      # @param payload [String] The raw webhook payload as a string
      #
      # @return [Dodopayments::Models::AbandonedCheckoutDetectedWebhookEvent, Dodopayments::Models::AbandonedCheckoutRecoveredWebhookEvent, Dodopayments::Models::CheckoutSessionBlockedWebhookEvent, Dodopayments::Models::CheckoutSessionCreatedWebhookEvent, Dodopayments::Models::CheckoutSessionExpiredWebhookEvent, Dodopayments::Models::CheckoutSessionUpdatedWebhookEvent, Dodopayments::Models::CreditAddedWebhookEvent, Dodopayments::Models::CreditAutoTopUpFailedWebhookEvent, Dodopayments::Models::CreditAutoTopUpSucceededWebhookEvent, Dodopayments::Models::CreditBalanceLowWebhookEvent, Dodopayments::Models::CreditDeductedWebhookEvent, Dodopayments::Models::CreditExpiredWebhookEvent, Dodopayments::Models::CreditManualAdjustmentWebhookEvent, Dodopayments::Models::CreditOverageChargedWebhookEvent, Dodopayments::Models::CreditOverageResetWebhookEvent, Dodopayments::Models::CreditRolledOverWebhookEvent, Dodopayments::Models::CreditRolloverForfeitedWebhookEvent, Dodopayments::Models::CustomerCreatedWebhookEvent, Dodopayments::Models::CustomerUpdatedWebhookEvent, Dodopayments::Models::DiscountCreatedWebhookEvent, Dodopayments::Models::DiscountDeletedWebhookEvent, Dodopayments::Models::DiscountUpdatedWebhookEvent, Dodopayments::Models::DisputeAcceptedWebhookEvent, Dodopayments::Models::DisputeCancelledWebhookEvent, Dodopayments::Models::DisputeChallengedWebhookEvent, Dodopayments::Models::DisputeExpiredWebhookEvent, Dodopayments::Models::DisputeLostWebhookEvent, Dodopayments::Models::DisputeOpenedWebhookEvent, Dodopayments::Models::DisputeWonWebhookEvent, Dodopayments::Models::DunningRecoveredWebhookEvent, Dodopayments::Models::DunningStartedWebhookEvent, Dodopayments::Models::EntitlementGrantCreatedWebhookEvent, Dodopayments::Models::EntitlementGrantDeliveredWebhookEvent, Dodopayments::Models::EntitlementGrantFailedWebhookEvent, Dodopayments::Models::EntitlementGrantRevokedWebhookEvent, Dodopayments::Models::InvoiceFinalizedWebhookEvent, Dodopayments::Models::InvoiceMarkedUncollectableWebhookEvent, Dodopayments::Models::InvoicePaidWebhookEvent, Dodopayments::Models::InvoicePastDueWebhookEvent, Dodopayments::Models::InvoicePaymentFailedWebhookEvent, Dodopayments::Models::InvoiceReopenedWebhookEvent, Dodopayments::Models::InvoiceSentWebhookEvent, Dodopayments::Models::InvoiceVoidedWebhookEvent, Dodopayments::Models::LicenseKeyCreatedWebhookEvent, Dodopayments::Models::PaymentCancelledWebhookEvent, Dodopayments::Models::PaymentFailedWebhookEvent, Dodopayments::Models::PaymentProcessingWebhookEvent, Dodopayments::Models::PaymentSucceededWebhookEvent, Dodopayments::Models::PayoutCreatedWebhookEvent, Dodopayments::Models::PayoutFailedWebhookEvent, Dodopayments::Models::PayoutInProgressWebhookEvent, Dodopayments::Models::PayoutOnHoldWebhookEvent, Dodopayments::Models::PayoutSuccessWebhookEvent, Dodopayments::Models::ProductCreatedWebhookEvent, Dodopayments::Models::ProductUpdatedWebhookEvent, Dodopayments::Models::RefundFailedWebhookEvent, Dodopayments::Models::RefundSucceededWebhookEvent, Dodopayments::Models::SubscriptionActiveWebhookEvent, Dodopayments::Models::SubscriptionCancelledWebhookEvent, Dodopayments::Models::SubscriptionExpiredWebhookEvent, Dodopayments::Models::SubscriptionFailedWebhookEvent, Dodopayments::Models::SubscriptionOnHoldWebhookEvent, Dodopayments::Models::SubscriptionPastDueWebhookEvent, Dodopayments::Models::SubscriptionPausedWebhookEvent, Dodopayments::Models::SubscriptionPaymentMethodInactiveWebhookEvent, Dodopayments::Models::SubscriptionPlanChangedWebhookEvent, Dodopayments::Models::SubscriptionReactivatedWebhookEvent, Dodopayments::Models::SubscriptionRenewedWebhookEvent, Dodopayments::Models::SubscriptionUnpausedWebhookEvent, Dodopayments::Models::SubscriptionUpcomingResumeWebhookEvent, Dodopayments::Models::SubscriptionUpdatePaymentMethodWebhookEvent, Dodopayments::Models::SubscriptionUpdatedWebhookEvent, Dodopayments::Models::UnknownWebhookEvent]
      def unsafe_unwrap(payload)
        parsed = JSON.parse(payload, symbolize_names: true)
        # An event type that this version of the library does not know has a class of its own.
        if Dodopayments::Models::UnsafeUnwrapWebhookEvent.resolve_variant(parsed).nil?
          return Dodopayments::Internal::Type::Converter.coerce(Dodopayments::Models::UnknownWebhookEvent, parsed)
        end
        Dodopayments::Internal::Type::Converter.coerce(Dodopayments::Models::UnsafeUnwrapWebhookEvent, parsed)
      end

      # @param payload [String] The raw webhook payload as a string
      #
      # @param headers [Hash{String=>String, Array<String>}, Enumerable] The HTTP headers that came with the payload: a hash, a Rack env or the header
      # object of a web framework
      #
      # @param key [String, nil] The webhook signing key
      #
      # @return [Dodopayments::Models::AbandonedCheckoutDetectedWebhookEvent, Dodopayments::Models::AbandonedCheckoutRecoveredWebhookEvent, Dodopayments::Models::CheckoutSessionBlockedWebhookEvent, Dodopayments::Models::CheckoutSessionCreatedWebhookEvent, Dodopayments::Models::CheckoutSessionExpiredWebhookEvent, Dodopayments::Models::CheckoutSessionUpdatedWebhookEvent, Dodopayments::Models::CreditAddedWebhookEvent, Dodopayments::Models::CreditAutoTopUpFailedWebhookEvent, Dodopayments::Models::CreditAutoTopUpSucceededWebhookEvent, Dodopayments::Models::CreditBalanceLowWebhookEvent, Dodopayments::Models::CreditDeductedWebhookEvent, Dodopayments::Models::CreditExpiredWebhookEvent, Dodopayments::Models::CreditManualAdjustmentWebhookEvent, Dodopayments::Models::CreditOverageChargedWebhookEvent, Dodopayments::Models::CreditOverageResetWebhookEvent, Dodopayments::Models::CreditRolledOverWebhookEvent, Dodopayments::Models::CreditRolloverForfeitedWebhookEvent, Dodopayments::Models::CustomerCreatedWebhookEvent, Dodopayments::Models::CustomerUpdatedWebhookEvent, Dodopayments::Models::DiscountCreatedWebhookEvent, Dodopayments::Models::DiscountDeletedWebhookEvent, Dodopayments::Models::DiscountUpdatedWebhookEvent, Dodopayments::Models::DisputeAcceptedWebhookEvent, Dodopayments::Models::DisputeCancelledWebhookEvent, Dodopayments::Models::DisputeChallengedWebhookEvent, Dodopayments::Models::DisputeExpiredWebhookEvent, Dodopayments::Models::DisputeLostWebhookEvent, Dodopayments::Models::DisputeOpenedWebhookEvent, Dodopayments::Models::DisputeWonWebhookEvent, Dodopayments::Models::DunningRecoveredWebhookEvent, Dodopayments::Models::DunningStartedWebhookEvent, Dodopayments::Models::EntitlementGrantCreatedWebhookEvent, Dodopayments::Models::EntitlementGrantDeliveredWebhookEvent, Dodopayments::Models::EntitlementGrantFailedWebhookEvent, Dodopayments::Models::EntitlementGrantRevokedWebhookEvent, Dodopayments::Models::InvoiceFinalizedWebhookEvent, Dodopayments::Models::InvoiceMarkedUncollectableWebhookEvent, Dodopayments::Models::InvoicePaidWebhookEvent, Dodopayments::Models::InvoicePastDueWebhookEvent, Dodopayments::Models::InvoicePaymentFailedWebhookEvent, Dodopayments::Models::InvoiceReopenedWebhookEvent, Dodopayments::Models::InvoiceSentWebhookEvent, Dodopayments::Models::InvoiceVoidedWebhookEvent, Dodopayments::Models::LicenseKeyCreatedWebhookEvent, Dodopayments::Models::PaymentCancelledWebhookEvent, Dodopayments::Models::PaymentFailedWebhookEvent, Dodopayments::Models::PaymentProcessingWebhookEvent, Dodopayments::Models::PaymentSucceededWebhookEvent, Dodopayments::Models::PayoutCreatedWebhookEvent, Dodopayments::Models::PayoutFailedWebhookEvent, Dodopayments::Models::PayoutInProgressWebhookEvent, Dodopayments::Models::PayoutOnHoldWebhookEvent, Dodopayments::Models::PayoutSuccessWebhookEvent, Dodopayments::Models::ProductCreatedWebhookEvent, Dodopayments::Models::ProductUpdatedWebhookEvent, Dodopayments::Models::RefundFailedWebhookEvent, Dodopayments::Models::RefundSucceededWebhookEvent, Dodopayments::Models::SubscriptionActiveWebhookEvent, Dodopayments::Models::SubscriptionCancelledWebhookEvent, Dodopayments::Models::SubscriptionExpiredWebhookEvent, Dodopayments::Models::SubscriptionFailedWebhookEvent, Dodopayments::Models::SubscriptionOnHoldWebhookEvent, Dodopayments::Models::SubscriptionPastDueWebhookEvent, Dodopayments::Models::SubscriptionPausedWebhookEvent, Dodopayments::Models::SubscriptionPaymentMethodInactiveWebhookEvent, Dodopayments::Models::SubscriptionPlanChangedWebhookEvent, Dodopayments::Models::SubscriptionReactivatedWebhookEvent, Dodopayments::Models::SubscriptionRenewedWebhookEvent, Dodopayments::Models::SubscriptionUnpausedWebhookEvent, Dodopayments::Models::SubscriptionUpcomingResumeWebhookEvent, Dodopayments::Models::SubscriptionUpdatePaymentMethodWebhookEvent, Dodopayments::Models::SubscriptionUpdatedWebhookEvent, Dodopayments::Models::UnknownWebhookEvent]
      def unwrap(payload, headers:, key: @client.webhook_key)
        if headers.nil?
          raise ArgumentError.new("Cannot verify a webhook without the headers that came with the payload")
        end

        if key.nil? || Base64.decode64(key.delete_prefix("whsec_")).empty?
          raise ArgumentError.new("Cannot verify a webhook without a key on either the client's webhook_key or passed in as an argument")
        end

        # A name can have any casing, or look like HTTP_WEBHOOK_ID in a Rack env. A header can have more than one value.
        values = {"webhook-id" => [], "webhook-timestamp" => [], "webhook-signature" => []}
        if headers.respond_to?(:each)
          headers.each do |name, value|
            values[name.to_s.downcase.tr("_", "-").delete_prefix("http-")]&.concat(Array(value))
          end
        end
        values.each { |name, found| found.concat(Array(headers[name])) if found.empty? }

        # A proxy can join the signatures with commas. The lookbehind keeps the time linear for a long header.
        signatures = values.fetch("webhook-signature").join(" ").gsub(/(?<!\s)\s*,\s*(?=v\d+[a-z]*,)/, " ")
        signed_headers = {
          "webhook-id" => values.fetch("webhook-id").first,
          "webhook-timestamp" => values.fetch("webhook-timestamp").first,
          "webhook-signature" => (signatures unless signatures.empty?)
        }

        ::StandardWebhooks::Webhook.new(key).verify(payload, signed_headers)

        parsed = JSON.parse(payload, symbolize_names: true)
        # An event type that this version of the library does not know has a class of its own.
        if Dodopayments::Models::UnwrapWebhookEvent.resolve_variant(parsed).nil?
          return Dodopayments::Internal::Type::Converter.coerce(Dodopayments::Models::UnknownWebhookEvent, parsed)
        end
        Dodopayments::Internal::Type::Converter.coerce(Dodopayments::Models::UnwrapWebhookEvent, parsed)
      end

      # @api private
      #
      # @param client [Dodopayments::Client]
      def initialize(client:)
        @client = client
        @headers = Dodopayments::Resources::Webhooks::Headers.new(client: client)
      end
    end
  end
end

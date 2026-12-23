# frozen_string_literal: true

module Dodopayments
  module Models
    class SubscriptionUpcomingResumeWebhookEvent < Dodopayments::Internal::Type::BaseModel
      # @!attribute business_id
      #   The business identifier
      #
      #   @return [String]
      required :business_id, String

      # @!attribute data
      #   Subscription payload sent on a webhook. It carries every field of
      #   `SubscriptionResponse`, plus the grace-period deadline.
      #
      #   @return [Dodopayments::Models::SubscriptionUpcomingResumeWebhookEvent::Data]
      required :data, -> { Dodopayments::SubscriptionUpcomingResumeWebhookEvent::Data }

      # @!attribute timestamp
      #   The timestamp of when the event occurred
      #
      #   @return [Time]
      required :timestamp, Time

      # @!attribute type
      #   The event type
      #
      #   @return [Symbol, :"subscription.upcoming_resume"]
      required :type, const: :"subscription.upcoming_resume"

      # @!method initialize(business_id:, data:, timestamp:, type: :"subscription.upcoming_resume")
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::SubscriptionUpcomingResumeWebhookEvent} for more details.
      #
      #   @param business_id [String] The business identifier
      #
      #   @param data [Dodopayments::Models::SubscriptionUpcomingResumeWebhookEvent::Data] Subscription payload sent on a webhook. It carries every field of
      #
      #   @param timestamp [Time] The timestamp of when the event occurred
      #
      #   @param type [Symbol, :"subscription.upcoming_resume"] The event type

      # @see Dodopayments::Models::SubscriptionUpcomingResumeWebhookEvent#data
      class Data < Dodopayments::Models::Subscription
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

        # @!method initialize(past_due_ends_at: nil, payment_id: nil)
        #   Some parameter documentations has been truncated, see
        #   {Dodopayments::Models::SubscriptionUpcomingResumeWebhookEvent::Data} for more
        #   details.
        #
        #   Subscription payload sent on a webhook. It carries every field of
        #   `SubscriptionResponse`, plus the grace-period deadline.
        #
        #   @param past_due_ends_at [Time, nil] Time when the grace period ends. The subscription moves to `on_hold` or
        #
        #   @param payment_id [String, nil] Identifier of the payment that caused this event.
      end
    end
  end
end

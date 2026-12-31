# frozen_string_literal: true

module Dodopayments
  module Models
    # @see Dodopayments::Resources::Moderation#retrieve_usage
    class ModerationRetrieveUsageResponse < Dodopayments::Internal::Type::BaseModel
      # @!attribute daily
      #   Your billable screens per UTC day for the last 30 days, charged or not. A day
      #   with no screens is not in the list.
      #
      #   @return [Array<Dodopayments::Models::ModerationRetrieveUsageResponse::Daily>]
      required :daily,
               -> { Dodopayments::Internal::Type::ArrayOf[Dodopayments::Models::ModerationRetrieveUsageResponse::Daily] }

      # @!attribute screens_to_next_block
      #   Billable screens still needed to fill the next block of 1000. A full block is
      #   charged within one hour, so this value is 1000 when your unbilled screens fill
      #   whole blocks.
      #
      #   @return [Integer]
      required :screens_to_next_block, Integer

      # @!attribute test_screens
      #   Your real test-mode screens for this week. Null in live mode, and when test mode
      #   has no real screens at this time.
      #
      #   @return [Dodopayments::Models::ModerationRetrieveUsageResponse::TestScreens, nil]
      required :test_screens,
               -> { Dodopayments::Models::ModerationRetrieveUsageResponse::TestScreens },
               nil?: true

      # @!attribute unbilled_screens
      #   Billable screens that Dodo Payments has not charged for yet.
      #
      #   @return [Integer]
      required :unbilled_screens, Integer

      # @!method initialize(daily:, screens_to_next_block:, test_screens:, unbilled_screens:)
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::ModerationRetrieveUsageResponse} for more details.
      #
      #   Your moderation usage.
      #
      #   @param daily [Array<Dodopayments::Models::ModerationRetrieveUsageResponse::Daily>] Your billable screens per UTC day for the last 30 days, charged or not. A day wi
      #
      #   @param screens_to_next_block [Integer] Billable screens still needed to fill the next block of 1000. A full block is ch
      #
      #   @param test_screens [Dodopayments::Models::ModerationRetrieveUsageResponse::TestScreens, nil] Your real test-mode screens for this week. Null in live mode, and when test mode
      #
      #   @param unbilled_screens [Integer] Billable screens that Dodo Payments has not charged for yet.

      class Daily < Dodopayments::Internal::Type::BaseModel
        # @!attribute date
        #   The UTC day.
        #
        #   @return [Date]
        required :date, Date

        # @!attribute screens
        #   Billable screens on that day.
        #
        #   @return [Integer]
        required :screens, Integer

        # @!method initialize(date:, screens:)
        #   @param date [Date] The UTC day.
        #
        #   @param screens [Integer] Billable screens on that day.
      end

      # @see Dodopayments::Models::ModerationRetrieveUsageResponse#test_screens
      class TestScreens < Dodopayments::Internal::Type::BaseModel
        # @!attribute remaining
        #   The real test-mode screens that remain this week.
        #
        #   @return [Integer]
        required :remaining, Integer

        # @!attribute resets_at
        #   The start of the next week, Monday at 00:00 UTC. `used` then starts at 0 again.
        #
        #   @return [Time]
        required :resets_at, Time

        # @!attribute used
        #   The real test-mode screens that you used this week. A screen in progress also
        #   counts. A screen that returns an error does not count.
        #
        #   @return [Integer]
        required :used, Integer

        # @!attribute weekly_limit
        #   The number of real test-mode screens for each week.
        #
        #   @return [Integer]
        required :weekly_limit, Integer

        # @!method initialize(remaining:, resets_at:, used:, weekly_limit:)
        #   Some parameter documentations has been truncated, see
        #   {Dodopayments::Models::ModerationRetrieveUsageResponse::TestScreens} for more
        #   details.
        #
        #   Your real test-mode screens for this week. Null in live mode, and when test mode
        #   has no real screens at this time.
        #
        #   @param remaining [Integer] The real test-mode screens that remain this week.
        #
        #   @param resets_at [Time] The start of the next week, Monday at 00:00 UTC. `used` then starts at 0 again.
        #
        #   @param used [Integer] The real test-mode screens that you used this week. A screen in progress also co
        #
        #   @param weekly_limit [Integer] The number of real test-mode screens for each week.
      end
    end
  end
end

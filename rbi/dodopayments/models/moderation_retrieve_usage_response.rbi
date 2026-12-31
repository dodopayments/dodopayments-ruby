# typed: strong

module Dodopayments
  module Models
    class ModerationRetrieveUsageResponse < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::Models::ModerationRetrieveUsageResponse,
            Dodopayments::Internal::AnyHash
          )
        end

      # Your billable screens per UTC day for the last 30 days, charged or not. A day
      # with no screens is not in the list.
      sig do
        returns(
          T::Array[Dodopayments::Models::ModerationRetrieveUsageResponse::Daily]
        )
      end
      attr_accessor :daily

      # Billable screens still needed to fill the next block of 1000. A full block is
      # charged within one hour, so this value is 1000 when your unbilled screens fill
      # whole blocks.
      sig { returns(Integer) }
      attr_accessor :screens_to_next_block

      # Your real test-mode screens for this week. Null in live mode, and when test mode
      # has no real screens at this time.
      sig do
        returns(
          T.nilable(
            Dodopayments::Models::ModerationRetrieveUsageResponse::TestScreens
          )
        )
      end
      attr_reader :test_screens

      sig do
        params(
          test_screens:
            T.nilable(
              Dodopayments::Models::ModerationRetrieveUsageResponse::TestScreens::OrHash
            )
        ).void
      end
      attr_writer :test_screens

      # Billable screens that Dodo Payments has not charged for yet.
      sig { returns(Integer) }
      attr_accessor :unbilled_screens

      # Your moderation usage.
      sig do
        params(
          daily:
            T::Array[
              Dodopayments::Models::ModerationRetrieveUsageResponse::Daily::OrHash
            ],
          screens_to_next_block: Integer,
          test_screens:
            T.nilable(
              Dodopayments::Models::ModerationRetrieveUsageResponse::TestScreens::OrHash
            ),
          unbilled_screens: Integer
        ).returns(T.attached_class)
      end
      def self.new(
        # Your billable screens per UTC day for the last 30 days, charged or not. A day
        # with no screens is not in the list.
        daily:,
        # Billable screens still needed to fill the next block of 1000. A full block is
        # charged within one hour, so this value is 1000 when your unbilled screens fill
        # whole blocks.
        screens_to_next_block:,
        # Your real test-mode screens for this week. Null in live mode, and when test mode
        # has no real screens at this time.
        test_screens:,
        # Billable screens that Dodo Payments has not charged for yet.
        unbilled_screens:
      )
      end

      sig do
        override.returns(
          {
            daily:
              T::Array[
                Dodopayments::Models::ModerationRetrieveUsageResponse::Daily
              ],
            screens_to_next_block: Integer,
            test_screens:
              T.nilable(
                Dodopayments::Models::ModerationRetrieveUsageResponse::TestScreens
              ),
            unbilled_screens: Integer
          }
        )
      end
      def to_hash
      end

      class Daily < Dodopayments::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::Models::ModerationRetrieveUsageResponse::Daily,
              Dodopayments::Internal::AnyHash
            )
          end

        # The UTC day.
        sig { returns(Date) }
        attr_accessor :date

        # Billable screens on that day.
        sig { returns(Integer) }
        attr_accessor :screens

        sig { params(date: Date, screens: Integer).returns(T.attached_class) }
        def self.new(
          # The UTC day.
          date:,
          # Billable screens on that day.
          screens:
        )
        end

        sig { override.returns({ date: Date, screens: Integer }) }
        def to_hash
        end
      end

      class TestScreens < Dodopayments::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::Models::ModerationRetrieveUsageResponse::TestScreens,
              Dodopayments::Internal::AnyHash
            )
          end

        # The real test-mode screens that remain this week.
        sig { returns(Integer) }
        attr_accessor :remaining

        # The start of the next week, Monday at 00:00 UTC. `used` then starts at 0 again.
        sig { returns(Time) }
        attr_accessor :resets_at

        # The real test-mode screens that you used this week. A screen in progress also
        # counts. A screen that returns an error does not count.
        sig { returns(Integer) }
        attr_accessor :used

        # The number of real test-mode screens for each week.
        sig { returns(Integer) }
        attr_accessor :weekly_limit

        # Your real test-mode screens for this week. Null in live mode, and when test mode
        # has no real screens at this time.
        sig do
          params(
            remaining: Integer,
            resets_at: Time,
            used: Integer,
            weekly_limit: Integer
          ).returns(T.attached_class)
        end
        def self.new(
          # The real test-mode screens that remain this week.
          remaining:,
          # The start of the next week, Monday at 00:00 UTC. `used` then starts at 0 again.
          resets_at:,
          # The real test-mode screens that you used this week. A screen in progress also
          # counts. A screen that returns an error does not count.
          used:,
          # The number of real test-mode screens for each week.
          weekly_limit:
        )
        end

        sig do
          override.returns(
            {
              remaining: Integer,
              resets_at: Time,
              used: Integer,
              weekly_limit: Integer
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end

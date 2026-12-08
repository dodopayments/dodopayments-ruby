# typed: strong

module Dodopayments
  module Resources
    class SecurityHistory
      # Gives one page of the Security History of the business, newest first.
      sig do
        params(
          action: T::Array[String],
          actor_type:
            T::Array[
              Dodopayments::SecurityHistoryListParams::ActorType::OrSymbol
            ],
          actor_user_id: T::Array[String],
          category: T::Array[String],
          created_at_gte: Time,
          created_at_lte: Time,
          credential_id: T::Array[String],
          cursor: String,
          device_id: T::Array[String],
          ip_address: String,
          mode: Dodopayments::SecurityHistoryListParams::Mode::OrSymbol,
          page_size: Integer,
          surface:
            T::Array[
              Dodopayments::SecurityHistoryListParams::Surface::OrSymbol
            ],
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(
          Dodopayments::Internal::ItemsCursorPagination[
            Dodopayments::AuditEntry
          ]
        )
      end
      def list(
        # A maximum of 50 values, each with a maximum of 256 characters.
        action: nil,
        # A maximum of 50 values.
        actor_type: nil,
        # A maximum of 50 values, each with a maximum of 256 characters.
        actor_user_id: nil,
        # A maximum of 50 values, each with a maximum of 256 characters.
        category: nil,
        # Only the entries at this time or later, in UTC. The default is 30 days before
        # `created_at_lte`.
        created_at_gte: nil,
        # Only the entries at this time or before, in UTC. The default is the current
        # time.
        created_at_lte: nil,
        # A maximum of 50 values, each with a maximum of 256 characters.
        credential_id: nil,
        # The `next_cursor` value of the page before.
        cursor: nil,
        # A maximum of 50 values, each with a maximum of 256 characters.
        device_id: nil,
        # A maximum of 256 characters.
        ip_address: nil,
        # Only the entries of this mode. With no value, the result has the entries of the
        # two modes.
        mode: nil,
        # From 1 to 100. The default is 50.
        page_size: nil,
        # A maximum of 50 values.
        surface: nil,
        request_options: {}
      )
      end

      # @api private
      sig { params(client: Dodopayments::Client).returns(T.attached_class) }
      def self.new(client:)
      end
    end
  end
end

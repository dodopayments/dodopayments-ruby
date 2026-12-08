# typed: strong

module Dodopayments
  module Resources
    class AuditLogs
      # Gives one entry of the Audit Log, with its bodies and its headers.
      sig do
        params(
          id: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::AuditEntry)
      end
      def retrieve(
        # The ID of the entry
        id,
        request_options: {}
      )
      end

      # Gives one page of the Audit Log of the business in the mode of the API key,
      # newest first.
      sig do
        params(
          action: T::Array[String],
          actor_type:
            T::Array[Dodopayments::AuditLogListParams::ActorType::OrSymbol],
          actor_user_id: T::Array[String],
          category: T::Array[String],
          created_at_gte: Time,
          created_at_lte: Time,
          credential_id: T::Array[String],
          cursor: String,
          customer_email: String,
          http_method: T::Array[String],
          ip_address: String,
          page_size: Integer,
          search: String,
          status: T::Array[Dodopayments::AuditLogListParams::Status::OrSymbol],
          surface:
            T::Array[Dodopayments::AuditLogListParams::Surface::OrSymbol],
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
        # Only the entries of the customer with this email. A maximum of 256 characters.
        customer_email: nil,
        # For example `POST`. A maximum of 50 values, each with a maximum of 256
        # characters.
        http_method: nil,
        # A maximum of 256 characters.
        ip_address: nil,
        # From 1 to 100. The default is 50.
        page_size: nil,
        # An object ID or a request ID, with a maximum of 256 characters.
        search: nil,
        # A maximum of 50 values.
        status: nil,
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

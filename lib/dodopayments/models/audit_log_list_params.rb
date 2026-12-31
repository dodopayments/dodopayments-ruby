# frozen_string_literal: true

module Dodopayments
  module Models
    # @see Dodopayments::Resources::AuditLogs#list
    class AuditLogListParams < Dodopayments::Internal::Type::BaseModel
      extend Dodopayments::Internal::Type::RequestParameters::Converter
      include Dodopayments::Internal::Type::RequestParameters

      # @!attribute action
      #   A maximum of 50 values, each with a maximum of 256 characters.
      #
      #   @return [Array<String>, nil]
      optional :action, Dodopayments::Internal::Type::ArrayOf[String]

      # @!attribute actor_type
      #   A maximum of 50 values.
      #
      #   @return [Array<Symbol, Dodopayments::Models::AuditLogListParams::ActorType>, nil]
      optional :actor_type,
               -> { Dodopayments::Internal::Type::ArrayOf[enum: Dodopayments::AuditLogListParams::ActorType] }

      # @!attribute actor_user_id
      #   A maximum of 50 values, each with a maximum of 256 characters.
      #
      #   @return [Array<String>, nil]
      optional :actor_user_id, Dodopayments::Internal::Type::ArrayOf[String]

      # @!attribute category
      #   A maximum of 50 values, each with a maximum of 256 characters.
      #
      #   @return [Array<String>, nil]
      optional :category, Dodopayments::Internal::Type::ArrayOf[String]

      # @!attribute created_at_gte
      #   Only the entries at this time or later, in UTC. The default is 30 days before
      #   `created_at_lte`.
      #
      #   @return [Time, nil]
      optional :created_at_gte, Time

      # @!attribute created_at_lte
      #   Only the entries at this time or before, in UTC. The default is the current
      #   time.
      #
      #   @return [Time, nil]
      optional :created_at_lte, Time

      # @!attribute credential_id
      #   A maximum of 50 values, each with a maximum of 256 characters.
      #
      #   @return [Array<String>, nil]
      optional :credential_id, Dodopayments::Internal::Type::ArrayOf[String]

      # @!attribute cursor
      #   The `next_cursor` value of the page before.
      #
      #   @return [String, nil]
      optional :cursor, String

      # @!attribute customer_email
      #   Only the entries of the customer with this email. A maximum of 256 characters.
      #
      #   @return [String, nil]
      optional :customer_email, String

      # @!attribute http_method
      #   For example `POST`. A maximum of 50 values, each with a maximum of 256
      #   characters.
      #
      #   @return [Array<String>, nil]
      optional :http_method, Dodopayments::Internal::Type::ArrayOf[String]

      # @!attribute ip_address
      #   A maximum of 256 characters.
      #
      #   @return [String, nil]
      optional :ip_address, String

      # @!attribute page_size
      #   From 1 to 100. The default is 50.
      #
      #   @return [Integer, nil]
      optional :page_size, Integer

      # @!attribute search
      #   An object ID or a request ID, with a maximum of 256 characters.
      #
      #   @return [String, nil]
      optional :search, String

      # @!attribute status
      #   A maximum of 50 values.
      #
      #   @return [Array<Symbol, Dodopayments::Models::AuditLogListParams::Status>, nil]
      optional :status,
               -> { Dodopayments::Internal::Type::ArrayOf[enum: Dodopayments::AuditLogListParams::Status] }

      # @!attribute surface
      #   A maximum of 50 values.
      #
      #   @return [Array<Symbol, Dodopayments::Models::AuditLogListParams::Surface>, nil]
      optional :surface,
               -> { Dodopayments::Internal::Type::ArrayOf[enum: Dodopayments::AuditLogListParams::Surface] }

      # @!method initialize(action: nil, actor_type: nil, actor_user_id: nil, category: nil, created_at_gte: nil, created_at_lte: nil, credential_id: nil, cursor: nil, customer_email: nil, http_method: nil, ip_address: nil, page_size: nil, search: nil, status: nil, surface: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::AuditLogListParams} for more details.
      #
      #   @param action [Array<String>] A maximum of 50 values, each with a maximum of 256 characters.
      #
      #   @param actor_type [Array<Symbol, Dodopayments::Models::AuditLogListParams::ActorType>] A maximum of 50 values.
      #
      #   @param actor_user_id [Array<String>] A maximum of 50 values, each with a maximum of 256 characters.
      #
      #   @param category [Array<String>] A maximum of 50 values, each with a maximum of 256 characters.
      #
      #   @param created_at_gte [Time] Only the entries at this time or later, in UTC. The default is 30 days before
      #
      #   @param created_at_lte [Time] Only the entries at this time or before, in UTC. The default is the current time
      #
      #   @param credential_id [Array<String>] A maximum of 50 values, each with a maximum of 256 characters.
      #
      #   @param cursor [String] The `next_cursor` value of the page before.
      #
      #   @param customer_email [String] Only the entries of the customer with this email. A maximum of 256 characters.
      #
      #   @param http_method [Array<String>] For example `POST`. A maximum of 50 values, each with a maximum of 256 character
      #
      #   @param ip_address [String] A maximum of 256 characters.
      #
      #   @param page_size [Integer] From 1 to 100. The default is 50.
      #
      #   @param search [String] An object ID or a request ID, with a maximum of 256 characters.
      #
      #   @param status [Array<Symbol, Dodopayments::Models::AuditLogListParams::Status>] A maximum of 50 values.
      #
      #   @param surface [Array<Symbol, Dodopayments::Models::AuditLogListParams::Surface>] A maximum of 50 values.
      #
      #   @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}]

      # The type of the Actor of an Audit Entry.
      module ActorType
        extend Dodopayments::Internal::Type::Enum

        MERCHANT_USER = :merchant_user
        API_KEY = :api_key
        OAUTH_CLIENT = :oauth_client
        CUSTOMER = :customer
        DODO_TEAM = :dodo_team
        SYSTEM = :system
        CONNECTED_ACCOUNT = :connected_account

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # The status that a read shows. The table stores `interrupted` as `pending`.
      module Status
        extend Dodopayments::Internal::Type::Enum

        PENDING = :pending
        SUCCEEDED = :succeeded
        FAILED = :failed
        INTERRUPTED = :interrupted

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # The Surface of an Audit Entry.
      module Surface
        extend Dodopayments::Internal::Type::Enum

        DASHBOARD = :dashboard
        API = :api
        MCP = :mcp
        SENTRA = :sentra
        CUSTOMER_PORTAL = :customer_portal
        DODO_INTERNAL = :dodo_internal
        SYSTEM = :system
        CONNECTED_ACCOUNT_PORTAL = :connected_account_portal

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end

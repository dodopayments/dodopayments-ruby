# typed: strong

module Dodopayments
  module Models
    class AuditLogListParams < Dodopayments::Internal::Type::BaseModel
      extend Dodopayments::Internal::Type::RequestParameters::Converter
      include Dodopayments::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::AuditLogListParams,
            Dodopayments::Internal::AnyHash
          )
        end

      # A maximum of 50 values, each with a maximum of 256 characters.
      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :action

      sig { params(action: T::Array[String]).void }
      attr_writer :action

      # A maximum of 50 values.
      sig do
        returns(
          T.nilable(
            T::Array[Dodopayments::AuditLogListParams::ActorType::OrSymbol]
          )
        )
      end
      attr_reader :actor_type

      sig do
        params(
          actor_type:
            T::Array[Dodopayments::AuditLogListParams::ActorType::OrSymbol]
        ).void
      end
      attr_writer :actor_type

      # A maximum of 50 values, each with a maximum of 256 characters.
      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :actor_user_id

      sig { params(actor_user_id: T::Array[String]).void }
      attr_writer :actor_user_id

      # A maximum of 50 values, each with a maximum of 256 characters.
      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :category

      sig { params(category: T::Array[String]).void }
      attr_writer :category

      # Only the entries at this time or later, in UTC. The default is 30 days before
      # `created_at_lte`.
      sig { returns(T.nilable(Time)) }
      attr_reader :created_at_gte

      sig { params(created_at_gte: Time).void }
      attr_writer :created_at_gte

      # Only the entries at this time or before, in UTC. The default is the current
      # time.
      sig { returns(T.nilable(Time)) }
      attr_reader :created_at_lte

      sig { params(created_at_lte: Time).void }
      attr_writer :created_at_lte

      # A maximum of 50 values, each with a maximum of 256 characters.
      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :credential_id

      sig { params(credential_id: T::Array[String]).void }
      attr_writer :credential_id

      # The `next_cursor` value of the page before.
      sig { returns(T.nilable(String)) }
      attr_reader :cursor

      sig { params(cursor: String).void }
      attr_writer :cursor

      # Only the entries of the customer with this email. A maximum of 256 characters.
      sig { returns(T.nilable(String)) }
      attr_reader :customer_email

      sig { params(customer_email: String).void }
      attr_writer :customer_email

      # For example `POST`. A maximum of 50 values, each with a maximum of 256
      # characters.
      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :http_method

      sig { params(http_method: T::Array[String]).void }
      attr_writer :http_method

      # A maximum of 256 characters.
      sig { returns(T.nilable(String)) }
      attr_reader :ip_address

      sig { params(ip_address: String).void }
      attr_writer :ip_address

      # From 1 to 100. The default is 50.
      sig { returns(T.nilable(Integer)) }
      attr_reader :page_size

      sig { params(page_size: Integer).void }
      attr_writer :page_size

      # An object ID or a request ID, with a maximum of 256 characters.
      sig { returns(T.nilable(String)) }
      attr_reader :search

      sig { params(search: String).void }
      attr_writer :search

      # A maximum of 50 values.
      sig do
        returns(
          T.nilable(
            T::Array[Dodopayments::AuditLogListParams::Status::OrSymbol]
          )
        )
      end
      attr_reader :status

      sig do
        params(
          status: T::Array[Dodopayments::AuditLogListParams::Status::OrSymbol]
        ).void
      end
      attr_writer :status

      # A maximum of 50 values.
      sig do
        returns(
          T.nilable(
            T::Array[Dodopayments::AuditLogListParams::Surface::OrSymbol]
          )
        )
      end
      attr_reader :surface

      sig do
        params(
          surface: T::Array[Dodopayments::AuditLogListParams::Surface::OrSymbol]
        ).void
      end
      attr_writer :surface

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
        ).returns(T.attached_class)
      end
      def self.new(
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

      sig do
        override.returns(
          {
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
            status:
              T::Array[Dodopayments::AuditLogListParams::Status::OrSymbol],
            surface:
              T::Array[Dodopayments::AuditLogListParams::Surface::OrSymbol],
            request_options: Dodopayments::RequestOptions
          }
        )
      end
      def to_hash
      end

      # The type of the Actor of an Audit Entry.
      module ActorType
        extend Dodopayments::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Dodopayments::AuditLogListParams::ActorType)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        MERCHANT_USER =
          T.let(
            :merchant_user,
            Dodopayments::AuditLogListParams::ActorType::TaggedSymbol
          )
        API_KEY =
          T.let(
            :api_key,
            Dodopayments::AuditLogListParams::ActorType::TaggedSymbol
          )
        OAUTH_CLIENT =
          T.let(
            :oauth_client,
            Dodopayments::AuditLogListParams::ActorType::TaggedSymbol
          )
        CUSTOMER =
          T.let(
            :customer,
            Dodopayments::AuditLogListParams::ActorType::TaggedSymbol
          )
        DODO_TEAM =
          T.let(
            :dodo_team,
            Dodopayments::AuditLogListParams::ActorType::TaggedSymbol
          )
        SYSTEM =
          T.let(
            :system,
            Dodopayments::AuditLogListParams::ActorType::TaggedSymbol
          )
        CONNECTED_ACCOUNT =
          T.let(
            :connected_account,
            Dodopayments::AuditLogListParams::ActorType::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[Dodopayments::AuditLogListParams::ActorType::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      # The status that a read shows. The table stores `interrupted` as `pending`.
      module Status
        extend Dodopayments::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Dodopayments::AuditLogListParams::Status)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        PENDING =
          T.let(
            :pending,
            Dodopayments::AuditLogListParams::Status::TaggedSymbol
          )
        SUCCEEDED =
          T.let(
            :succeeded,
            Dodopayments::AuditLogListParams::Status::TaggedSymbol
          )
        FAILED =
          T.let(:failed, Dodopayments::AuditLogListParams::Status::TaggedSymbol)
        INTERRUPTED =
          T.let(
            :interrupted,
            Dodopayments::AuditLogListParams::Status::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[Dodopayments::AuditLogListParams::Status::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      # The Surface of an Audit Entry.
      module Surface
        extend Dodopayments::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Dodopayments::AuditLogListParams::Surface)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        DASHBOARD =
          T.let(
            :dashboard,
            Dodopayments::AuditLogListParams::Surface::TaggedSymbol
          )
        API =
          T.let(:api, Dodopayments::AuditLogListParams::Surface::TaggedSymbol)
        MCP =
          T.let(:mcp, Dodopayments::AuditLogListParams::Surface::TaggedSymbol)
        SENTRA =
          T.let(
            :sentra,
            Dodopayments::AuditLogListParams::Surface::TaggedSymbol
          )
        CUSTOMER_PORTAL =
          T.let(
            :customer_portal,
            Dodopayments::AuditLogListParams::Surface::TaggedSymbol
          )
        DODO_INTERNAL =
          T.let(
            :dodo_internal,
            Dodopayments::AuditLogListParams::Surface::TaggedSymbol
          )
        SYSTEM =
          T.let(
            :system,
            Dodopayments::AuditLogListParams::Surface::TaggedSymbol
          )
        CONNECTED_ACCOUNT_PORTAL =
          T.let(
            :connected_account_portal,
            Dodopayments::AuditLogListParams::Surface::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[Dodopayments::AuditLogListParams::Surface::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end

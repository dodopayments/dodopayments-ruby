# typed: strong

module Dodopayments
  module Models
    class SecurityHistoryListParams < Dodopayments::Internal::Type::BaseModel
      extend Dodopayments::Internal::Type::RequestParameters::Converter
      include Dodopayments::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::SecurityHistoryListParams,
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
            T::Array[
              Dodopayments::SecurityHistoryListParams::ActorType::OrSymbol
            ]
          )
        )
      end
      attr_reader :actor_type

      sig do
        params(
          actor_type:
            T::Array[
              Dodopayments::SecurityHistoryListParams::ActorType::OrSymbol
            ]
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

      # A maximum of 50 values, each with a maximum of 256 characters.
      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :device_id

      sig { params(device_id: T::Array[String]).void }
      attr_writer :device_id

      # A maximum of 256 characters.
      sig { returns(T.nilable(String)) }
      attr_reader :ip_address

      sig { params(ip_address: String).void }
      attr_writer :ip_address

      # Only the entries of this mode. With no value, the result has the entries of the
      # two modes.
      sig do
        returns(
          T.nilable(Dodopayments::SecurityHistoryListParams::Mode::OrSymbol)
        )
      end
      attr_reader :mode

      sig do
        params(
          mode: Dodopayments::SecurityHistoryListParams::Mode::OrSymbol
        ).void
      end
      attr_writer :mode

      # From 1 to 100. The default is 50.
      sig { returns(T.nilable(Integer)) }
      attr_reader :page_size

      sig { params(page_size: Integer).void }
      attr_writer :page_size

      # A maximum of 50 values.
      sig do
        returns(
          T.nilable(
            T::Array[Dodopayments::SecurityHistoryListParams::Surface::OrSymbol]
          )
        )
      end
      attr_reader :surface

      sig do
        params(
          surface:
            T::Array[Dodopayments::SecurityHistoryListParams::Surface::OrSymbol]
        ).void
      end
      attr_writer :surface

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

      sig do
        override.returns(
          {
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
            T.all(Symbol, Dodopayments::SecurityHistoryListParams::ActorType)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        MERCHANT_USER =
          T.let(
            :merchant_user,
            Dodopayments::SecurityHistoryListParams::ActorType::TaggedSymbol
          )
        API_KEY =
          T.let(
            :api_key,
            Dodopayments::SecurityHistoryListParams::ActorType::TaggedSymbol
          )
        OAUTH_CLIENT =
          T.let(
            :oauth_client,
            Dodopayments::SecurityHistoryListParams::ActorType::TaggedSymbol
          )
        CUSTOMER =
          T.let(
            :customer,
            Dodopayments::SecurityHistoryListParams::ActorType::TaggedSymbol
          )
        DODO_TEAM =
          T.let(
            :dodo_team,
            Dodopayments::SecurityHistoryListParams::ActorType::TaggedSymbol
          )
        SYSTEM =
          T.let(
            :system,
            Dodopayments::SecurityHistoryListParams::ActorType::TaggedSymbol
          )
        CONNECTED_ACCOUNT =
          T.let(
            :connected_account,
            Dodopayments::SecurityHistoryListParams::ActorType::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Dodopayments::SecurityHistoryListParams::ActorType::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      # Only the entries of this mode. With no value, the result has the entries of the
      # two modes.
      module Mode
        extend Dodopayments::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Dodopayments::SecurityHistoryListParams::Mode)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        LIVE =
          T.let(
            :live,
            Dodopayments::SecurityHistoryListParams::Mode::TaggedSymbol
          )
        TEST =
          T.let(
            :test,
            Dodopayments::SecurityHistoryListParams::Mode::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Dodopayments::SecurityHistoryListParams::Mode::TaggedSymbol
            ]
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
            T.all(Symbol, Dodopayments::SecurityHistoryListParams::Surface)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        DASHBOARD =
          T.let(
            :dashboard,
            Dodopayments::SecurityHistoryListParams::Surface::TaggedSymbol
          )
        API =
          T.let(
            :api,
            Dodopayments::SecurityHistoryListParams::Surface::TaggedSymbol
          )
        MCP =
          T.let(
            :mcp,
            Dodopayments::SecurityHistoryListParams::Surface::TaggedSymbol
          )
        SENTRA =
          T.let(
            :sentra,
            Dodopayments::SecurityHistoryListParams::Surface::TaggedSymbol
          )
        CUSTOMER_PORTAL =
          T.let(
            :customer_portal,
            Dodopayments::SecurityHistoryListParams::Surface::TaggedSymbol
          )
        DODO_INTERNAL =
          T.let(
            :dodo_internal,
            Dodopayments::SecurityHistoryListParams::Surface::TaggedSymbol
          )
        SYSTEM =
          T.let(
            :system,
            Dodopayments::SecurityHistoryListParams::Surface::TaggedSymbol
          )
        CONNECTED_ACCOUNT_PORTAL =
          T.let(
            :connected_account_portal,
            Dodopayments::SecurityHistoryListParams::Surface::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Dodopayments::SecurityHistoryListParams::Surface::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end
    end
  end
end

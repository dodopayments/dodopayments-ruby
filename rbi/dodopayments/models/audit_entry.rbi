# typed: strong

module Dodopayments
  module Models
    class AuditEntry < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Dodopayments::AuditEntry, Dodopayments::Internal::AnyHash)
        end

      sig { returns(String) }
      attr_accessor :id

      # The name of the operation, for example `create_refund`.
      sig { returns(String) }
      attr_accessor :action

      sig { returns(Dodopayments::AuditEntry::Actor) }
      attr_reader :actor

      sig { params(actor: Dodopayments::AuditEntry::Actor::OrHash).void }
      attr_writer :actor

      sig { returns(String) }
      attr_accessor :category

      # The fields that the action changed, each with its value before and after.
      sig { returns(T.anything) }
      attr_accessor :changes

      sig { returns(Dodopayments::AuditEntry::Context) }
      attr_reader :context

      sig { params(context: Dodopayments::AuditEntry::Context::OrHash).void }
      attr_writer :context

      # The time of the request or of the event, in UTC.
      sig { returns(Time) }
      attr_accessor :created_at

      sig { returns(Dodopayments::AuditEntry::Device) }
      attr_reader :device

      sig { params(device: Dodopayments::AuditEntry::Device::OrHash).void }
      attr_writer :device

      # The client IP address and its location.
      sig { returns(Dodopayments::AuditEntry::IP) }
      attr_reader :ip

      sig { params(ip: Dodopayments::AuditEntry::IP::OrHash).void }
      attr_writer :ip

      # The log that holds an Audit Entry.
      sig { returns(Dodopayments::AuditEntry::Log::TaggedSymbol) }
      attr_accessor :log

      # The IDs of the objects of the action.
      sig { returns(T::Array[String]) }
      attr_accessor :object_ids

      sig { returns(Dodopayments::AuditEntry::Request) }
      attr_reader :request

      sig { params(request: Dodopayments::AuditEntry::Request::OrHash).void }
      attr_writer :request

      # The status that a read shows. The table stores `interrupted` as `pending`.
      sig { returns(Dodopayments::AuditEntry::Status::TaggedSymbol) }
      attr_accessor :status

      # One sentence that gives the action of the Actor.
      sig { returns(String) }
      attr_accessor :summary

      # The Surface of an Audit Entry.
      sig { returns(Dodopayments::AuditEntry::Surface::TaggedSymbol) }
      attr_accessor :surface

      # Null for an entry with no error.
      sig { returns(T.nilable(Dodopayments::AuditEntry::Error)) }
      attr_reader :error

      sig do
        params(error: T.nilable(Dodopayments::AuditEntry::Error::OrHash)).void
      end
      attr_writer :error

      # Null for an entry with no recorded response.
      sig { returns(T.nilable(Dodopayments::AuditEntry::Response)) }
      attr_reader :response

      sig do
        params(
          response: T.nilable(Dodopayments::AuditEntry::Response::OrHash)
        ).void
      end
      attr_writer :response

      # One Audit Entry. A text field with no value is null.
      sig do
        params(
          id: String,
          action: String,
          actor: Dodopayments::AuditEntry::Actor::OrHash,
          category: String,
          changes: T.anything,
          context: Dodopayments::AuditEntry::Context::OrHash,
          created_at: Time,
          device: Dodopayments::AuditEntry::Device::OrHash,
          ip: Dodopayments::AuditEntry::IP::OrHash,
          log: Dodopayments::AuditEntry::Log::OrSymbol,
          object_ids: T::Array[String],
          request: Dodopayments::AuditEntry::Request::OrHash,
          status: Dodopayments::AuditEntry::Status::OrSymbol,
          summary: String,
          surface: Dodopayments::AuditEntry::Surface::OrSymbol,
          error: T.nilable(Dodopayments::AuditEntry::Error::OrHash),
          response: T.nilable(Dodopayments::AuditEntry::Response::OrHash)
        ).returns(T.attached_class)
      end
      def self.new(
        id:,
        # The name of the operation, for example `create_refund`.
        action:,
        actor:,
        category:,
        # The fields that the action changed, each with its value before and after.
        changes:,
        context:,
        # The time of the request or of the event, in UTC.
        created_at:,
        device:,
        # The client IP address and its location.
        ip:,
        # The log that holds an Audit Entry.
        log:,
        # The IDs of the objects of the action.
        object_ids:,
        request:,
        # The status that a read shows. The table stores `interrupted` as `pending`.
        status:,
        # One sentence that gives the action of the Actor.
        summary:,
        # The Surface of an Audit Entry.
        surface:,
        # Null for an entry with no error.
        error: nil,
        # Null for an entry with no recorded response.
        response: nil
      )
      end

      sig do
        override.returns(
          {
            id: String,
            action: String,
            actor: Dodopayments::AuditEntry::Actor,
            category: String,
            changes: T.anything,
            context: Dodopayments::AuditEntry::Context,
            created_at: Time,
            device: Dodopayments::AuditEntry::Device,
            ip: Dodopayments::AuditEntry::IP,
            log: Dodopayments::AuditEntry::Log::TaggedSymbol,
            object_ids: T::Array[String],
            request: Dodopayments::AuditEntry::Request,
            status: Dodopayments::AuditEntry::Status::TaggedSymbol,
            summary: String,
            surface: Dodopayments::AuditEntry::Surface::TaggedSymbol,
            error: T.nilable(Dodopayments::AuditEntry::Error),
            response: T.nilable(Dodopayments::AuditEntry::Response)
          }
        )
      end
      def to_hash
      end

      class Actor < Dodopayments::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::AuditEntry::Actor,
              Dodopayments::Internal::AnyHash
            )
          end

        # The type of the Actor of an Audit Entry.
        sig { returns(Dodopayments::AuditEntry::Actor::Type::TaggedSymbol) }
        attr_accessor :type

        # The ID of the API key or of the OAuth client.
        sig { returns(T.nilable(String)) }
        attr_accessor :credential_id

        sig { returns(T.nilable(String)) }
        attr_accessor :credential_name

        sig { returns(T.nilable(String)) }
        attr_accessor :customer_id

        # For a `customer` Actor, the email of the customer.
        sig { returns(T.nilable(String)) }
        attr_accessor :email

        sig { returns(T.nilable(String)) }
        attr_accessor :name

        sig { returns(T.nilable(String)) }
        attr_accessor :role

        sig do
          params(
            type: Dodopayments::AuditEntry::Actor::Type::OrSymbol,
            credential_id: T.nilable(String),
            credential_name: T.nilable(String),
            customer_id: T.nilable(String),
            email: T.nilable(String),
            name: T.nilable(String),
            role: T.nilable(String)
          ).returns(T.attached_class)
        end
        def self.new(
          # The type of the Actor of an Audit Entry.
          type:,
          # The ID of the API key or of the OAuth client.
          credential_id: nil,
          credential_name: nil,
          customer_id: nil,
          # For a `customer` Actor, the email of the customer.
          email: nil,
          name: nil,
          role: nil
        )
        end

        sig do
          override.returns(
            {
              type: Dodopayments::AuditEntry::Actor::Type::TaggedSymbol,
              credential_id: T.nilable(String),
              credential_name: T.nilable(String),
              customer_id: T.nilable(String),
              email: T.nilable(String),
              name: T.nilable(String),
              role: T.nilable(String)
            }
          )
        end
        def to_hash
        end

        # The type of the Actor of an Audit Entry.
        module Type
          extend Dodopayments::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Dodopayments::AuditEntry::Actor::Type)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          MERCHANT_USER =
            T.let(
              :merchant_user,
              Dodopayments::AuditEntry::Actor::Type::TaggedSymbol
            )
          API_KEY =
            T.let(:api_key, Dodopayments::AuditEntry::Actor::Type::TaggedSymbol)
          OAUTH_CLIENT =
            T.let(
              :oauth_client,
              Dodopayments::AuditEntry::Actor::Type::TaggedSymbol
            )
          CUSTOMER =
            T.let(
              :customer,
              Dodopayments::AuditEntry::Actor::Type::TaggedSymbol
            )
          DODO_TEAM =
            T.let(
              :dodo_team,
              Dodopayments::AuditEntry::Actor::Type::TaggedSymbol
            )
          SYSTEM =
            T.let(:system, Dodopayments::AuditEntry::Actor::Type::TaggedSymbol)
          CONNECTED_ACCOUNT =
            T.let(
              :connected_account,
              Dodopayments::AuditEntry::Actor::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[Dodopayments::AuditEntry::Actor::Type::TaggedSymbol]
            )
          end
          def self.values
          end
        end
      end

      class Context < Dodopayments::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::AuditEntry::Context,
              Dodopayments::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :business_id

        sig { returns(T.nilable(String)) }
        attr_accessor :brand_id

        # Null for an entry with no mode. Such an entry is in each mode.
        sig { returns(T.nilable(T::Boolean)) }
        attr_accessor :live_mode

        sig do
          params(
            business_id: String,
            brand_id: T.nilable(String),
            live_mode: T.nilable(T::Boolean)
          ).returns(T.attached_class)
        end
        def self.new(
          business_id:,
          brand_id: nil,
          # Null for an entry with no mode. Such an entry is in each mode.
          live_mode: nil
        )
        end

        sig do
          override.returns(
            {
              business_id: String,
              brand_id: T.nilable(String),
              live_mode: T.nilable(T::Boolean)
            }
          )
        end
        def to_hash
        end
      end

      class Device < Dodopayments::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::AuditEntry::Device,
              Dodopayments::Internal::AnyHash
            )
          end

        # A hash of the Device ID.
        sig { returns(T.nilable(String)) }
        attr_accessor :id

        sig { returns(T.nilable(String)) }
        attr_accessor :user_agent

        sig do
          params(id: T.nilable(String), user_agent: T.nilable(String)).returns(
            T.attached_class
          )
        end
        def self.new(
          # A hash of the Device ID.
          id: nil,
          user_agent: nil
        )
        end

        sig do
          override.returns(
            { id: T.nilable(String), user_agent: T.nilable(String) }
          )
        end
        def to_hash
        end
      end

      class IP < Dodopayments::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Dodopayments::AuditEntry::IP, Dodopayments::Internal::AnyHash)
          end

        sig { returns(T.nilable(String)) }
        attr_accessor :address

        sig { returns(T.nilable(String)) }
        attr_accessor :city

        sig { returns(T.nilable(String)) }
        attr_accessor :country

        sig { returns(T.nilable(Float)) }
        attr_accessor :latitude

        sig { returns(T.nilable(Float)) }
        attr_accessor :longitude

        # The client IP address and its location.
        sig do
          params(
            address: T.nilable(String),
            city: T.nilable(String),
            country: T.nilable(String),
            latitude: T.nilable(Float),
            longitude: T.nilable(Float)
          ).returns(T.attached_class)
        end
        def self.new(
          address: nil,
          city: nil,
          country: nil,
          latitude: nil,
          longitude: nil
        )
        end

        sig do
          override.returns(
            {
              address: T.nilable(String),
              city: T.nilable(String),
              country: T.nilable(String),
              latitude: T.nilable(Float),
              longitude: T.nilable(Float)
            }
          )
        end
        def to_hash
        end
      end

      # The log that holds an Audit Entry.
      module Log
        extend Dodopayments::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Dodopayments::AuditEntry::Log) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        SECURITY = T.let(:security, Dodopayments::AuditEntry::Log::TaggedSymbol)
        AUDIT = T.let(:audit, Dodopayments::AuditEntry::Log::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Dodopayments::AuditEntry::Log::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      class Request < Dodopayments::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::AuditEntry::Request,
              Dodopayments::Internal::AnyHash
            )
          end

        # The size of the request body in bytes.
        sig { returns(Integer) }
        attr_accessor :body_bytes

        # The request ID.
        sig { returns(T.nilable(String)) }
        attr_accessor :id

        # Only the detail route gives this field. Null for an entry with no stored body.
        sig { returns(T.nilable(String)) }
        attr_accessor :body

        sig { returns(T.nilable(String)) }
        attr_accessor :endpoint

        # Only the detail route gives this field. Null for an entry with no stored
        # headers.
        sig { returns(T.nilable(T.anything)) }
        attr_accessor :headers

        # Null for an entry with no request.
        sig { returns(T.nilable(String)) }
        attr_accessor :method_

        sig do
          params(
            body_bytes: Integer,
            id: T.nilable(String),
            body: T.nilable(String),
            endpoint: T.nilable(String),
            headers: T.nilable(T.anything),
            method_: T.nilable(String)
          ).returns(T.attached_class)
        end
        def self.new(
          # The size of the request body in bytes.
          body_bytes:,
          # The request ID.
          id: nil,
          # Only the detail route gives this field. Null for an entry with no stored body.
          body: nil,
          endpoint: nil,
          # Only the detail route gives this field. Null for an entry with no stored
          # headers.
          headers: nil,
          # Null for an entry with no request.
          method_: nil
        )
        end

        sig do
          override.returns(
            {
              body_bytes: Integer,
              id: T.nilable(String),
              body: T.nilable(String),
              endpoint: T.nilable(String),
              headers: T.nilable(T.anything),
              method_: T.nilable(String)
            }
          )
        end
        def to_hash
        end
      end

      # The status that a read shows. The table stores `interrupted` as `pending`.
      module Status
        extend Dodopayments::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Dodopayments::AuditEntry::Status) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        PENDING =
          T.let(:pending, Dodopayments::AuditEntry::Status::TaggedSymbol)
        SUCCEEDED =
          T.let(:succeeded, Dodopayments::AuditEntry::Status::TaggedSymbol)
        FAILED = T.let(:failed, Dodopayments::AuditEntry::Status::TaggedSymbol)
        INTERRUPTED =
          T.let(:interrupted, Dodopayments::AuditEntry::Status::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Dodopayments::AuditEntry::Status::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      # The Surface of an Audit Entry.
      module Surface
        extend Dodopayments::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Dodopayments::AuditEntry::Surface) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        DASHBOARD =
          T.let(:dashboard, Dodopayments::AuditEntry::Surface::TaggedSymbol)
        API = T.let(:api, Dodopayments::AuditEntry::Surface::TaggedSymbol)
        MCP = T.let(:mcp, Dodopayments::AuditEntry::Surface::TaggedSymbol)
        SENTRA = T.let(:sentra, Dodopayments::AuditEntry::Surface::TaggedSymbol)
        CUSTOMER_PORTAL =
          T.let(
            :customer_portal,
            Dodopayments::AuditEntry::Surface::TaggedSymbol
          )
        DODO_INTERNAL =
          T.let(:dodo_internal, Dodopayments::AuditEntry::Surface::TaggedSymbol)
        SYSTEM = T.let(:system, Dodopayments::AuditEntry::Surface::TaggedSymbol)
        CONNECTED_ACCOUNT_PORTAL =
          T.let(
            :connected_account_portal,
            Dodopayments::AuditEntry::Surface::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[Dodopayments::AuditEntry::Surface::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      class Error < Dodopayments::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::AuditEntry::Error,
              Dodopayments::Internal::AnyHash
            )
          end

        sig { returns(T.nilable(String)) }
        attr_accessor :code

        sig { returns(T.nilable(String)) }
        attr_accessor :message

        # Null for an entry with no error.
        sig do
          params(code: T.nilable(String), message: T.nilable(String)).returns(
            T.attached_class
          )
        end
        def self.new(code: nil, message: nil)
        end

        sig do
          override.returns(
            { code: T.nilable(String), message: T.nilable(String) }
          )
        end
        def to_hash
        end
      end

      class Response < Dodopayments::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::AuditEntry::Response,
              Dodopayments::Internal::AnyHash
            )
          end

        # The size of the response body in bytes.
        sig { returns(Integer) }
        attr_accessor :body_bytes

        sig { returns(Integer) }
        attr_accessor :http_status

        # Only the detail route gives this field. Null for an entry with no stored body.
        sig { returns(T.nilable(String)) }
        attr_accessor :body

        # Only the detail route gives this field. Null for an entry with no stored
        # headers.
        sig { returns(T.nilable(T.anything)) }
        attr_accessor :headers

        # Null for an entry with no recorded response.
        sig do
          params(
            body_bytes: Integer,
            http_status: Integer,
            body: T.nilable(String),
            headers: T.nilable(T.anything)
          ).returns(T.attached_class)
        end
        def self.new(
          # The size of the response body in bytes.
          body_bytes:,
          http_status:,
          # Only the detail route gives this field. Null for an entry with no stored body.
          body: nil,
          # Only the detail route gives this field. Null for an entry with no stored
          # headers.
          headers: nil
        )
        end

        sig do
          override.returns(
            {
              body_bytes: Integer,
              http_status: Integer,
              body: T.nilable(String),
              headers: T.nilable(T.anything)
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end

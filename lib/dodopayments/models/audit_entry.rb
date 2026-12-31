# frozen_string_literal: true

module Dodopayments
  module Models
    # @see Dodopayments::Resources::AuditLogs#retrieve
    class AuditEntry < Dodopayments::Internal::Type::BaseModel
      # @!attribute id
      #
      #   @return [String]
      required :id, String

      # @!attribute action
      #   The name of the operation, for example `create_refund`.
      #
      #   @return [String]
      required :action, String

      # @!attribute actor
      #
      #   @return [Dodopayments::Models::AuditEntry::Actor]
      required :actor, -> { Dodopayments::AuditEntry::Actor }

      # @!attribute category
      #
      #   @return [String]
      required :category, String

      # @!attribute changes
      #   The fields that the action changed, each with its value before and after.
      #
      #   @return [Object]
      required :changes, Dodopayments::Internal::Type::Unknown

      # @!attribute context
      #
      #   @return [Dodopayments::Models::AuditEntry::Context]
      required :context, -> { Dodopayments::AuditEntry::Context }

      # @!attribute created_at
      #   The time of the request or of the event, in UTC.
      #
      #   @return [Time]
      required :created_at, Time

      # @!attribute device
      #
      #   @return [Dodopayments::Models::AuditEntry::Device]
      required :device, -> { Dodopayments::AuditEntry::Device }

      # @!attribute ip
      #   The client IP address and its location.
      #
      #   @return [Dodopayments::Models::AuditEntry::IP]
      required :ip, -> { Dodopayments::AuditEntry::IP }

      # @!attribute log
      #   The log that holds an Audit Entry.
      #
      #   @return [Symbol, Dodopayments::Models::AuditEntry::Log]
      required :log, enum: -> { Dodopayments::AuditEntry::Log }

      # @!attribute object_ids
      #   The IDs of the objects of the action.
      #
      #   @return [Array<String>]
      required :object_ids, Dodopayments::Internal::Type::ArrayOf[String]

      # @!attribute request
      #
      #   @return [Dodopayments::Models::AuditEntry::Request]
      required :request, -> { Dodopayments::AuditEntry::Request }

      # @!attribute status
      #   The status that a read shows. The table stores `interrupted` as `pending`.
      #
      #   @return [Symbol, Dodopayments::Models::AuditEntry::Status]
      required :status, enum: -> { Dodopayments::AuditEntry::Status }

      # @!attribute summary
      #   One sentence that gives the action of the Actor.
      #
      #   @return [String]
      required :summary, String

      # @!attribute surface
      #   The Surface of an Audit Entry.
      #
      #   @return [Symbol, Dodopayments::Models::AuditEntry::Surface]
      required :surface, enum: -> { Dodopayments::AuditEntry::Surface }

      # @!attribute error
      #   Null for an entry with no error.
      #
      #   @return [Dodopayments::Models::AuditEntry::Error, nil]
      optional :error, -> { Dodopayments::AuditEntry::Error }, nil?: true

      # @!attribute response
      #   Null for an entry with no recorded response.
      #
      #   @return [Dodopayments::Models::AuditEntry::Response, nil]
      optional :response, -> { Dodopayments::AuditEntry::Response }, nil?: true

      # @!method initialize(id:, action:, actor:, category:, changes:, context:, created_at:, device:, ip:, log:, object_ids:, request:, status:, summary:, surface:, error: nil, response: nil)
      #   One Audit Entry. A text field with no value is null.
      #
      #   @param id [String]
      #
      #   @param action [String] The name of the operation, for example `create_refund`.
      #
      #   @param actor [Dodopayments::Models::AuditEntry::Actor]
      #
      #   @param category [String]
      #
      #   @param changes [Object] The fields that the action changed, each with its value before and after.
      #
      #   @param context [Dodopayments::Models::AuditEntry::Context]
      #
      #   @param created_at [Time] The time of the request or of the event, in UTC.
      #
      #   @param device [Dodopayments::Models::AuditEntry::Device]
      #
      #   @param ip [Dodopayments::Models::AuditEntry::IP] The client IP address and its location.
      #
      #   @param log [Symbol, Dodopayments::Models::AuditEntry::Log] The log that holds an Audit Entry.
      #
      #   @param object_ids [Array<String>] The IDs of the objects of the action.
      #
      #   @param request [Dodopayments::Models::AuditEntry::Request]
      #
      #   @param status [Symbol, Dodopayments::Models::AuditEntry::Status] The status that a read shows. The table stores `interrupted` as `pending`.
      #
      #   @param summary [String] One sentence that gives the action of the Actor.
      #
      #   @param surface [Symbol, Dodopayments::Models::AuditEntry::Surface] The Surface of an Audit Entry.
      #
      #   @param error [Dodopayments::Models::AuditEntry::Error, nil] Null for an entry with no error.
      #
      #   @param response [Dodopayments::Models::AuditEntry::Response, nil] Null for an entry with no recorded response.

      # @see Dodopayments::Models::AuditEntry#actor
      class Actor < Dodopayments::Internal::Type::BaseModel
        # @!attribute type
        #   The type of the Actor of an Audit Entry.
        #
        #   @return [Symbol, Dodopayments::Models::AuditEntry::Actor::Type]
        required :type, enum: -> { Dodopayments::AuditEntry::Actor::Type }

        # @!attribute credential_id
        #   The ID of the API key or of the OAuth client.
        #
        #   @return [String, nil]
        optional :credential_id, String, nil?: true

        # @!attribute credential_name
        #
        #   @return [String, nil]
        optional :credential_name, String, nil?: true

        # @!attribute customer_id
        #
        #   @return [String, nil]
        optional :customer_id, String, nil?: true

        # @!attribute email
        #   For a `customer` Actor, the email of the customer.
        #
        #   @return [String, nil]
        optional :email, String, nil?: true

        # @!attribute name
        #
        #   @return [String, nil]
        optional :name, String, nil?: true

        # @!attribute role
        #
        #   @return [String, nil]
        optional :role, String, nil?: true

        # @!method initialize(type:, credential_id: nil, credential_name: nil, customer_id: nil, email: nil, name: nil, role: nil)
        #   @param type [Symbol, Dodopayments::Models::AuditEntry::Actor::Type] The type of the Actor of an Audit Entry.
        #
        #   @param credential_id [String, nil] The ID of the API key or of the OAuth client.
        #
        #   @param credential_name [String, nil]
        #
        #   @param customer_id [String, nil]
        #
        #   @param email [String, nil] For a `customer` Actor, the email of the customer.
        #
        #   @param name [String, nil]
        #
        #   @param role [String, nil]

        # The type of the Actor of an Audit Entry.
        #
        # @see Dodopayments::Models::AuditEntry::Actor#type
        module Type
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
      end

      # @see Dodopayments::Models::AuditEntry#context
      class Context < Dodopayments::Internal::Type::BaseModel
        # @!attribute business_id
        #
        #   @return [String]
        required :business_id, String

        # @!attribute brand_id
        #
        #   @return [String, nil]
        optional :brand_id, String, nil?: true

        # @!attribute live_mode
        #   Null for an entry with no mode. Such an entry is in each mode.
        #
        #   @return [Boolean, nil]
        optional :live_mode, Dodopayments::Internal::Type::Boolean, nil?: true

        # @!method initialize(business_id:, brand_id: nil, live_mode: nil)
        #   @param business_id [String]
        #
        #   @param brand_id [String, nil]
        #
        #   @param live_mode [Boolean, nil] Null for an entry with no mode. Such an entry is in each mode.
      end

      # @see Dodopayments::Models::AuditEntry#device
      class Device < Dodopayments::Internal::Type::BaseModel
        # @!attribute id
        #   A hash of the Device ID.
        #
        #   @return [String, nil]
        optional :id, String, nil?: true

        # @!attribute user_agent
        #
        #   @return [String, nil]
        optional :user_agent, String, nil?: true

        # @!method initialize(id: nil, user_agent: nil)
        #   @param id [String, nil] A hash of the Device ID.
        #
        #   @param user_agent [String, nil]
      end

      # @see Dodopayments::Models::AuditEntry#ip
      class IP < Dodopayments::Internal::Type::BaseModel
        # @!attribute address
        #
        #   @return [String, nil]
        optional :address, String, nil?: true

        # @!attribute city
        #
        #   @return [String, nil]
        optional :city, String, nil?: true

        # @!attribute country
        #
        #   @return [String, nil]
        optional :country, String, nil?: true

        # @!attribute latitude
        #
        #   @return [Float, nil]
        optional :latitude, Float, nil?: true

        # @!attribute longitude
        #
        #   @return [Float, nil]
        optional :longitude, Float, nil?: true

        # @!method initialize(address: nil, city: nil, country: nil, latitude: nil, longitude: nil)
        #   The client IP address and its location.
        #
        #   @param address [String, nil]
        #   @param city [String, nil]
        #   @param country [String, nil]
        #   @param latitude [Float, nil]
        #   @param longitude [Float, nil]
      end

      # The log that holds an Audit Entry.
      #
      # @see Dodopayments::Models::AuditEntry#log
      module Log
        extend Dodopayments::Internal::Type::Enum

        SECURITY = :security
        AUDIT = :audit

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # @see Dodopayments::Models::AuditEntry#request
      class Request < Dodopayments::Internal::Type::BaseModel
        # @!attribute body_bytes
        #   The size of the request body in bytes.
        #
        #   @return [Integer]
        required :body_bytes, Integer

        # @!attribute id
        #   The request ID.
        #
        #   @return [String, nil]
        optional :id, String, nil?: true

        # @!attribute body
        #   Only the detail route gives this field. Null for an entry with no stored body.
        #
        #   @return [String, nil]
        optional :body, String, nil?: true

        # @!attribute endpoint
        #
        #   @return [String, nil]
        optional :endpoint, String, nil?: true

        # @!attribute headers
        #   Only the detail route gives this field. Null for an entry with no stored
        #   headers.
        #
        #   @return [Object, nil]
        optional :headers, Dodopayments::Internal::Type::Unknown, nil?: true

        # @!attribute method_
        #   Null for an entry with no request.
        #
        #   @return [String, nil]
        optional :method_, String, api_name: :method, nil?: true

        # @!method initialize(body_bytes:, id: nil, body: nil, endpoint: nil, headers: nil, method_: nil)
        #   Some parameter documentations has been truncated, see
        #   {Dodopayments::Models::AuditEntry::Request} for more details.
        #
        #   @param body_bytes [Integer] The size of the request body in bytes.
        #
        #   @param id [String, nil] The request ID.
        #
        #   @param body [String, nil] Only the detail route gives this field. Null for an entry with no stored body.
        #
        #   @param endpoint [String, nil]
        #
        #   @param headers [Object, nil] Only the detail route gives this field. Null for an entry with no stored headers
        #
        #   @param method_ [String, nil] Null for an entry with no request.
      end

      # The status that a read shows. The table stores `interrupted` as `pending`.
      #
      # @see Dodopayments::Models::AuditEntry#status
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
      #
      # @see Dodopayments::Models::AuditEntry#surface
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

      # @see Dodopayments::Models::AuditEntry#error
      class Error < Dodopayments::Internal::Type::BaseModel
        # @!attribute code
        #
        #   @return [String, nil]
        optional :code, String, nil?: true

        # @!attribute message
        #
        #   @return [String, nil]
        optional :message, String, nil?: true

        # @!method initialize(code: nil, message: nil)
        #   Null for an entry with no error.
        #
        #   @param code [String, nil]
        #   @param message [String, nil]
      end

      # @see Dodopayments::Models::AuditEntry#response
      class Response < Dodopayments::Internal::Type::BaseModel
        # @!attribute body_bytes
        #   The size of the response body in bytes.
        #
        #   @return [Integer]
        required :body_bytes, Integer

        # @!attribute http_status
        #
        #   @return [Integer]
        required :http_status, Integer

        # @!attribute body
        #   Only the detail route gives this field. Null for an entry with no stored body.
        #
        #   @return [String, nil]
        optional :body, String, nil?: true

        # @!attribute headers
        #   Only the detail route gives this field. Null for an entry with no stored
        #   headers.
        #
        #   @return [Object, nil]
        optional :headers, Dodopayments::Internal::Type::Unknown, nil?: true

        # @!method initialize(body_bytes:, http_status:, body: nil, headers: nil)
        #   Some parameter documentations has been truncated, see
        #   {Dodopayments::Models::AuditEntry::Response} for more details.
        #
        #   Null for an entry with no recorded response.
        #
        #   @param body_bytes [Integer] The size of the response body in bytes.
        #
        #   @param http_status [Integer]
        #
        #   @param body [String, nil] Only the detail route gives this field. Null for an entry with no stored body.
        #
        #   @param headers [Object, nil] Only the detail route gives this field. Null for an entry with no stored headers
      end
    end
  end
end

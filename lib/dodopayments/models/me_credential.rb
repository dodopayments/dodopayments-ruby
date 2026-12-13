# frozen_string_literal: true

module Dodopayments
  module Models
    class MeCredential < Dodopayments::Internal::Type::BaseModel
      # @!attribute allowed_cidrs
      #   The IP ranges that can use the credential. Empty means no IP limit.
      #
      #   @return [Array<String>]
      required :allowed_cidrs, Dodopayments::Internal::Type::ArrayOf[String]

      # @!attribute scopes
      #
      #   @return [Array<String>]
      required :scopes, Dodopayments::Internal::Type::ArrayOf[String]

      # @!attribute type
      #   The kind of credential that a bearer token is.
      #
      #   @return [Symbol, Dodopayments::Models::CredentialKind]
      required :type, enum: -> { Dodopayments::CredentialKind }

      # @!attribute id
      #   The prefix of an API key, the grant ID of an OAuth token, or the token reference
      #   of a workload token.
      #
      #   @return [String, nil]
      optional :id, String, nil?: true

      # @!attribute created_at
      #   Absent for an OAuth token and a workload token.
      #
      #   @return [Time, nil]
      optional :created_at, Time, nil?: true

      # @!attribute expires_at
      #   The time when the credential stops working.
      #
      #   @return [Time, nil]
      optional :expires_at, Time, nil?: true

      # @!attribute name
      #
      #   @return [String, nil]
      optional :name, String, nil?: true

      # @!attribute never_expires
      #   True for an API key with no chosen expiry. Absent for an OAuth token and a
      #   workload token.
      #
      #   @return [Boolean, nil]
      optional :never_expires, Dodopayments::Internal::Type::Boolean, nil?: true

      # @!method initialize(allowed_cidrs:, scopes:, type:, id: nil, created_at: nil, expires_at: nil, name: nil, never_expires: nil)
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::MeCredential} for more details.
      #
      #   @param allowed_cidrs [Array<String>] The IP ranges that can use the credential. Empty means no IP limit.
      #
      #   @param scopes [Array<String>]
      #
      #   @param type [Symbol, Dodopayments::Models::CredentialKind] The kind of credential that a bearer token is.
      #
      #   @param id [String, nil] The prefix of an API key, the grant ID of an OAuth token, or the token reference
      #
      #   @param created_at [Time, nil] Absent for an OAuth token and a workload token.
      #
      #   @param expires_at [Time, nil] The time when the credential stops working.
      #
      #   @param name [String, nil]
      #
      #   @param never_expires [Boolean, nil] True for an API key with no chosen expiry. Absent for an OAuth token and a workl
    end
  end
end

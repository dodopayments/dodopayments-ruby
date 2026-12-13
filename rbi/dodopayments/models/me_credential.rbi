# typed: strong

module Dodopayments
  module Models
    class MeCredential < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Dodopayments::MeCredential, Dodopayments::Internal::AnyHash)
        end

      # The IP ranges that can use the credential. Empty means no IP limit.
      sig { returns(T::Array[String]) }
      attr_accessor :allowed_cidrs

      sig { returns(T::Array[String]) }
      attr_accessor :scopes

      # The kind of credential that a bearer token is.
      sig { returns(Dodopayments::CredentialKind::TaggedSymbol) }
      attr_accessor :type

      # The prefix of an API key, the grant ID of an OAuth token, or the token reference
      # of a workload token.
      sig { returns(T.nilable(String)) }
      attr_accessor :id

      # Absent for an OAuth token and a workload token.
      sig { returns(T.nilable(Time)) }
      attr_accessor :created_at

      # The time when the credential stops working.
      sig { returns(T.nilable(Time)) }
      attr_accessor :expires_at

      sig { returns(T.nilable(String)) }
      attr_accessor :name

      # True for an API key with no chosen expiry. Absent for an OAuth token and a
      # workload token.
      sig { returns(T.nilable(T::Boolean)) }
      attr_accessor :never_expires

      sig do
        params(
          allowed_cidrs: T::Array[String],
          scopes: T::Array[String],
          type: Dodopayments::CredentialKind::OrSymbol,
          id: T.nilable(String),
          created_at: T.nilable(Time),
          expires_at: T.nilable(Time),
          name: T.nilable(String),
          never_expires: T.nilable(T::Boolean)
        ).returns(T.attached_class)
      end
      def self.new(
        # The IP ranges that can use the credential. Empty means no IP limit.
        allowed_cidrs:,
        scopes:,
        # The kind of credential that a bearer token is.
        type:,
        # The prefix of an API key, the grant ID of an OAuth token, or the token reference
        # of a workload token.
        id: nil,
        # Absent for an OAuth token and a workload token.
        created_at: nil,
        # The time when the credential stops working.
        expires_at: nil,
        name: nil,
        # True for an API key with no chosen expiry. Absent for an OAuth token and a
        # workload token.
        never_expires: nil
      )
      end

      sig do
        override.returns(
          {
            allowed_cidrs: T::Array[String],
            scopes: T::Array[String],
            type: Dodopayments::CredentialKind::TaggedSymbol,
            id: T.nilable(String),
            created_at: T.nilable(Time),
            expires_at: T.nilable(Time),
            name: T.nilable(String),
            never_expires: T.nilable(T::Boolean)
          }
        )
      end
      def to_hash
      end
    end
  end
end

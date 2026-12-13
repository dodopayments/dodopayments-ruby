# typed: strong

module Dodopayments
  module Models
    # The kind of credential that a bearer token is.
    module CredentialKind
      extend Dodopayments::Internal::Type::Enum

      TaggedSymbol =
        T.type_alias { T.all(Symbol, Dodopayments::CredentialKind) }
      OrSymbol = T.type_alias { T.any(Symbol, String) }

      API_KEY = T.let(:api_key, Dodopayments::CredentialKind::TaggedSymbol)
      OAUTH = T.let(:oauth, Dodopayments::CredentialKind::TaggedSymbol)
      WORKLOAD = T.let(:workload, Dodopayments::CredentialKind::TaggedSymbol)

      sig do
        override.returns(T::Array[Dodopayments::CredentialKind::TaggedSymbol])
      end
      def self.values
      end
    end
  end
end

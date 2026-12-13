# frozen_string_literal: true

module Dodopayments
  module Models
    # The kind of credential that a bearer token is.
    module CredentialKind
      extend Dodopayments::Internal::Type::Enum

      API_KEY = :api_key
      OAUTH = :oauth
      WORKLOAD = :workload

      # @!method self.values
      #   @return [Array<Symbol>]
    end
  end
end

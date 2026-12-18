# frozen_string_literal: true

module Dodopayments
  module Models
    class DiscountCoverage < Dodopayments::Internal::Type::BaseModel
      # @!attribute code
      #
      #   @return [String]
      required :code, String

      # @!attribute covers
      #   Whether a code covers all the lines of its scope.
      #
      #   @return [Symbol, Dodopayments::Models::DiscountCoverage::Covers]
      required :covers, enum: -> { Dodopayments::DiscountCoverage::Covers }

      # @!method initialize(code:, covers:)
      #   The lines that one code of the cart covers.
      #
      #   @param code [String]
      #
      #   @param covers [Symbol, Dodopayments::Models::DiscountCoverage::Covers] Whether a code covers all the lines of its scope.

      # Whether a code covers all the lines of its scope.
      #
      # @see Dodopayments::Models::DiscountCoverage#covers
      module Covers
        extend Dodopayments::Internal::Type::Enum

        ALL = :all
        SOME = :some

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end

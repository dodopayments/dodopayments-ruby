# typed: strong

module Dodopayments
  module Models
    class DiscountCoverage < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Dodopayments::DiscountCoverage, Dodopayments::Internal::AnyHash)
        end

      sig { returns(String) }
      attr_accessor :code

      # Whether a code covers all the lines of its scope.
      sig { returns(Dodopayments::DiscountCoverage::Covers::TaggedSymbol) }
      attr_accessor :covers

      # The lines that one code of the cart covers.
      sig do
        params(
          code: String,
          covers: Dodopayments::DiscountCoverage::Covers::OrSymbol
        ).returns(T.attached_class)
      end
      def self.new(
        code:,
        # Whether a code covers all the lines of its scope.
        covers:
      )
      end

      sig do
        override.returns(
          {
            code: String,
            covers: Dodopayments::DiscountCoverage::Covers::TaggedSymbol
          }
        )
      end
      def to_hash
      end

      # Whether a code covers all the lines of its scope.
      module Covers
        extend Dodopayments::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Dodopayments::DiscountCoverage::Covers) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        ALL = T.let(:all, Dodopayments::DiscountCoverage::Covers::TaggedSymbol)
        SOME =
          T.let(:some, Dodopayments::DiscountCoverage::Covers::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Dodopayments::DiscountCoverage::Covers::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end

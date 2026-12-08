# typed: strong

module Dodopayments
  module Models
    class TranslationsListResponse < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::TranslationsListResponse,
            Dodopayments::Internal::AnyHash
          )
        end

      sig { returns(T::Array[Dodopayments::Translation]) }
      attr_accessor :items

      # The translations of an add-on, a product collection or a meter.
      sig do
        params(items: T::Array[Dodopayments::Translation::OrHash]).returns(
          T.attached_class
        )
      end
      def self.new(items:)
      end

      sig { override.returns({ items: T::Array[Dodopayments::Translation] }) }
      def to_hash
      end
    end
  end
end

# typed: strong

module Dodopayments
  module Models
    class UpsellLiveCollection < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::UpsellLiveCollection,
            Dodopayments::Internal::AnyHash
          )
        end

      sig { returns(String) }
      attr_accessor :collection_id

      sig { returns(String) }
      attr_accessor :funnel_id

      sig { returns(String) }
      attr_accessor :funnel_name

      sig do
        params(
          collection_id: String,
          funnel_id: String,
          funnel_name: String
        ).returns(T.attached_class)
      end
      def self.new(collection_id:, funnel_id:, funnel_name:)
      end

      sig do
        override.returns(
          { collection_id: String, funnel_id: String, funnel_name: String }
        )
      end
      def to_hash
      end
    end
  end
end

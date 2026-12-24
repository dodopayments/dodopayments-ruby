# typed: strong

module Dodopayments
  module Models
    module Disputes
      # The type of an evidence file.
      module EvidenceFileType
        extend Dodopayments::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Dodopayments::Disputes::EvidenceFileType)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        RECEIPT =
          T.let(
            :receipt,
            Dodopayments::Disputes::EvidenceFileType::TaggedSymbol
          )
        CUSTOMER_COMMUNICATION =
          T.let(
            :customer_communication,
            Dodopayments::Disputes::EvidenceFileType::TaggedSymbol
          )
        SHIPPING_DOCUMENTATION =
          T.let(
            :shipping_documentation,
            Dodopayments::Disputes::EvidenceFileType::TaggedSymbol
          )
        SERVICE_DOCUMENTATION =
          T.let(
            :service_documentation,
            Dodopayments::Disputes::EvidenceFileType::TaggedSymbol
          )
        REFUND_POLICY =
          T.let(
            :refund_policy,
            Dodopayments::Disputes::EvidenceFileType::TaggedSymbol
          )
        CANCELLATION_POLICY =
          T.let(
            :cancellation_policy,
            Dodopayments::Disputes::EvidenceFileType::TaggedSymbol
          )
        TERMS_OF_SERVICE =
          T.let(
            :terms_of_service,
            Dodopayments::Disputes::EvidenceFileType::TaggedSymbol
          )
        ACCESS_ACTIVITY_LOG =
          T.let(
            :access_activity_log,
            Dodopayments::Disputes::EvidenceFileType::TaggedSymbol
          )
        OTHER =
          T.let(:other, Dodopayments::Disputes::EvidenceFileType::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Dodopayments::Disputes::EvidenceFileType::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end

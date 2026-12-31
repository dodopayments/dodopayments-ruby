# typed: strong

module Dodopayments
  module Models
    class UpsellReport < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Dodopayments::UpsellReport, Dodopayments::Internal::AnyHash)
        end

      # The paths of the customers. An edge with no customer is not in the list.
      sig { returns(T::Array[Dodopayments::UpsellReportEdge]) }
      attr_accessor :edges

      # How many journeys started in the date range.
      sig { returns(Integer) }
      attr_accessor :journeys

      # Each offer of the version, the first offer first.
      sig { returns(T::Array[Dodopayments::UpsellReportOffer]) }
      attr_accessor :offers

      sig { returns(Integer) }
      attr_accessor :version_no

      # The result of one version of a funnel.
      sig do
        params(
          edges: T::Array[Dodopayments::UpsellReportEdge::OrHash],
          journeys: Integer,
          offers: T::Array[Dodopayments::UpsellReportOffer::OrHash],
          version_no: Integer
        ).returns(T.attached_class)
      end
      def self.new(
        # The paths of the customers. An edge with no customer is not in the list.
        edges:,
        # How many journeys started in the date range.
        journeys:,
        # Each offer of the version, the first offer first.
        offers:,
        version_no:
      )
      end

      sig do
        override.returns(
          {
            edges: T::Array[Dodopayments::UpsellReportEdge],
            journeys: Integer,
            offers: T::Array[Dodopayments::UpsellReportOffer],
            version_no: Integer
          }
        )
      end
      def to_hash
      end
    end
  end
end

# typed: strong

module Dodopayments
  module Models
    class UpsellFunnelRetrieveReportParams < Dodopayments::Internal::Type::BaseModel
      extend Dodopayments::Internal::Type::RequestParameters::Converter
      include Dodopayments::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::UpsellFunnelRetrieveReportParams,
            Dodopayments::Internal::AnyHash
          )
        end

      sig { returns(String) }
      attr_accessor :id

      # The report counts the journeys that started at or after this time. The default
      # is 30 days before `to`.
      sig { returns(T.nilable(Time)) }
      attr_reader :from

      sig { params(from: Time).void }
      attr_writer :from

      # The end of the date range. The default is now, and a later time counts as now.
      # The range can have a maximum of 366 days.
      sig { returns(T.nilable(Time)) }
      attr_reader :to

      sig { params(to: Time).void }
      attr_writer :to

      # The number of a published version. The default is the live version.
      sig { returns(T.nilable(Integer)) }
      attr_reader :version

      sig { params(version: Integer).void }
      attr_writer :version

      sig do
        params(
          id: String,
          from: Time,
          to: Time,
          version: Integer,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        id:,
        # The report counts the journeys that started at or after this time. The default
        # is 30 days before `to`.
        from: nil,
        # The end of the date range. The default is now, and a later time counts as now.
        # The range can have a maximum of 366 days.
        to: nil,
        # The number of a published version. The default is the live version.
        version: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            id: String,
            from: Time,
            to: Time,
            version: Integer,
            request_options: Dodopayments::RequestOptions
          }
        )
      end
      def to_hash
      end
    end
  end
end

# typed: strong

module Dodopayments
  module Models
    class UpsellFunnelListParams < Dodopayments::Internal::Type::BaseModel
      extend Dodopayments::Internal::Type::RequestParameters::Converter
      include Dodopayments::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::UpsellFunnelListParams,
            Dodopayments::Internal::AnyHash
          )
        end

      # The default is 0, the first page.
      sig { returns(T.nilable(Integer)) }
      attr_reader :page_number

      sig { params(page_number: Integer).void }
      attr_writer :page_number

      # 1 to 100. The default is 10.
      sig { returns(T.nilable(Integer)) }
      attr_reader :page_size

      sig { params(page_size: Integer).void }
      attr_writer :page_size

      # With no status, the list has the funnels of each status.
      sig { returns(T.nilable(Dodopayments::UpsellFunnelStatus::OrSymbol)) }
      attr_reader :status

      sig { params(status: Dodopayments::UpsellFunnelStatus::OrSymbol).void }
      attr_writer :status

      sig do
        params(
          page_number: Integer,
          page_size: Integer,
          status: Dodopayments::UpsellFunnelStatus::OrSymbol,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # The default is 0, the first page.
        page_number: nil,
        # 1 to 100. The default is 10.
        page_size: nil,
        # With no status, the list has the funnels of each status.
        status: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            page_number: Integer,
            page_size: Integer,
            status: Dodopayments::UpsellFunnelStatus::OrSymbol,
            request_options: Dodopayments::RequestOptions
          }
        )
      end
      def to_hash
      end
    end
  end
end

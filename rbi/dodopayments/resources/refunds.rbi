# typed: strong

module Dodopayments
  module Resources
    class Refunds
      sig do
        params(
          payment_id: String,
          currency: T.nilable(Dodopayments::Currency::OrSymbol),
          items:
            T.nilable(T::Array[Dodopayments::RefundCreateParams::Item::OrHash]),
          metadata: T::Hash[Symbol, Dodopayments::MetadataItem::Variants],
          reason: T.nilable(String),
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::Refund)
      end
      def create(
        # The unique identifier of the payment to be refunded.
        payment_id:,
        # The currency of every `items[].amount`. It must be the currency the customer
        # paid in. Without it, the amounts are in the settlement currency.
        currency: nil,
        # Partially Refund an Individual Item
        items: nil,
        # Additional metadata associated with the refund.
        metadata: nil,
        # The reason for the refund, if any. Maximum length is 3000 characters. Optional.
        reason: nil,
        request_options: {}
      )
      end

      sig do
        params(
          refund_id: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::Refund)
      end
      def retrieve(
        # Refund Id
        refund_id,
        request_options: {}
      )
      end

      sig do
        params(
          amount_gte: Integer,
          amount_lte: Integer,
          billing_country:
            T::Array[Dodopayments::RefundListParams::BillingCountry::OrSymbol],
          created_at_gte: Time,
          created_at_lte: Time,
          currency: Dodopayments::RefundListParams::Currency::OrSymbol,
          customer_id: String,
          page_number: Integer,
          page_size: Integer,
          q: String,
          sort_by: Dodopayments::RefundListParams::SortBy::OrSymbol,
          sort_order: Dodopayments::RefundListParams::SortOrder::OrSymbol,
          status: Dodopayments::RefundListParams::Status::OrSymbol,
          statuses: T::Array[Dodopayments::RefundListParams::Status::OrSymbol],
          subscription_id: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(
          Dodopayments::Internal::DefaultPageNumberPagination[
            Dodopayments::RefundListItem
          ]
        )
      end
      def list(
        # Get the refunds with an `amount` that is equal to or more than this value, in
        # the smallest unit of the refund currency.
        amount_gte: nil,
        # Get the refunds with an `amount` that is equal to or less than this value, in
        # the smallest unit of the refund currency.
        amount_lte: nil,
        # Filter by the billing country of the refunded payment. Each refund in the list
        # is for a payment with one of these countries.
        billing_country: nil,
        # Get events after this created time
        created_at_gte: nil,
        # Get events created before this time
        created_at_lte: nil,
        # Filter by currency
        currency: nil,
        # Filter by customer_id
        customer_id: nil,
        # Page number default is 0
        page_number: nil,
        # Page size default is 10 max is 100
        page_size: nil,
        # Find the refunds that contain this text in the refund id, the payment id, or the
        # id, name or email of the customer. The customer match needs the `customers:read`
        # scope. The text has 3 to 100 characters.
        q: nil,
        # The field that sets the order of the list. The default is `created_at`. `amount`
        # needs a `currency` filter. Refunds with the same value are in `created_at`
        # order, then in `refund_id` order. These orders also follow `sort_order`.
        sort_by: nil,
        # The direction of the sort. The default is `desc`.
        sort_order: nil,
        # Filter by status
        status: nil,
        # Filter by more than one status. Each refund in the list has one of these
        # statuses. With `status`, each refund must also have that status.
        statuses: nil,
        # Filter by subscription id
        subscription_id: nil,
        request_options: {}
      )
      end

      # @api private
      sig { params(client: Dodopayments::Client).returns(T.attached_class) }
      def self.new(client:)
      end
    end
  end
end

# typed: strong

module Dodopayments
  module Resources
    class Brands
      sig { returns(Dodopayments::Resources::Brands::Policies) }
      attr_reader :policies

      sig do
        params(
          description: T.nilable(String),
          name: T.nilable(String),
          statement_descriptor: T.nilable(String),
          support_email: T.nilable(String),
          url: T.nilable(String),
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::Brand)
      end
      def create(
        description: nil,
        name: nil,
        statement_descriptor: nil,
        support_email: nil,
        url: nil,
        request_options: {}
      )
      end

      # Thin handler just calls `get_brand` and wraps in `Json(...)`
      sig do
        params(
          id: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::Brand)
      end
      def retrieve(
        # Brand Id
        id,
        request_options: {}
      )
      end

      sig do
        params(
          id: String,
          description: T.nilable(String),
          image_id: T.nilable(String),
          name: T.nilable(String),
          statement_descriptor: T.nilable(String),
          support_email: T.nilable(String),
          url: T.nilable(String),
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::Brand)
      end
      def update(
        # Brand Id
        id,
        description: nil,
        # The UUID you got back from the presigned‐upload call
        image_id: nil,
        name: nil,
        statement_descriptor: nil,
        support_email: nil,
        url: nil,
        request_options: {}
      )
      end

      sig do
        params(
          include_archived: T::Boolean,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::Models::BrandListResponse)
      end
      def list(
        # Set to true to also list archived brands. Default false.
        include_archived: nil,
        request_options: {}
      )
      end

      # Archive a brand. Its products, live subscriptions, product collections, and
      # active website domains move to the `move_products_to` brand. Archive is
      # permanent.
      sig do
        params(
          id: String,
          move_products_to: T.nilable(String),
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::Models::BrandArchiveResponse)
      end
      def archive(
        # Brand Id
        id,
        # The brand that gets the products, the live subscriptions, the product
        # collections and the active website domains of the brand that you archive. It
        # must be a brand of the same business, and it must not be archived. The primary
        # brand (its brand id is the business id) is a valid target. Omit this field only
        # when the brand has none of these records.
        move_products_to: nil,
        request_options: {}
      )
      end

      sig do
        params(
          id: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::Models::BrandUpdateImagesResponse)
      end
      def update_images(
        # Brand Id
        id,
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

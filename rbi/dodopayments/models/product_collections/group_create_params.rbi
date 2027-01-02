# typed: strong

module Dodopayments
  module Models
    module ProductCollections
      class GroupCreateParams < Dodopayments::Models::ProductCollections::ProductCollectionGroupDetails
        extend Dodopayments::Internal::Type::RequestParameters::Converter
        include Dodopayments::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::ProductCollections::GroupCreateParams,
              Dodopayments::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :id

        sig do
          params(
            products:
              T::Array[Dodopayments::ProductCollections::GroupProduct::OrHash],
            id: String,
            group_name: T.nilable(String),
            status: T.nilable(T::Boolean),
            request_options: Dodopayments::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # Products in this group
          products:,
          id:,
          # Optional group name. Multiple groups can have null names, but named groups must
          # be unique per collection
          group_name: nil,
          # Status of the group (defaults to true if not provided)
          status: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              products:
                T::Array[Dodopayments::ProductCollections::GroupProduct],
              group_name: T.nilable(String),
              status: T.nilable(T::Boolean),
              id: String,
              request_options: Dodopayments::RequestOptions
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end

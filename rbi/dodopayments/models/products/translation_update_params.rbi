# typed: strong

module Dodopayments
  module Models
    module Products
      class TranslationUpdateParams < Dodopayments::Internal::Type::BaseModel
        extend Dodopayments::Internal::Type::RequestParameters::Converter
        include Dodopayments::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::Products::TranslationUpdateParams,
              Dodopayments::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :id

        # A locale that the checkout and the customer portal can show.
        #
        # The codes are a copy of the checkout locales. `GET /locales` lists them.
        sig { returns(Dodopayments::Locale::OrSymbol) }
        attr_accessor :locale

        # The translated description.
        sig { returns(T.nilable(String)) }
        attr_accessor :description

        # The translated name.
        sig { returns(T.nilable(String)) }
        attr_accessor :name

        # The translated receipt note.
        sig { returns(T.nilable(String)) }
        attr_accessor :receipt_note

        sig do
          params(
            id: String,
            locale: Dodopayments::Locale::OrSymbol,
            description: T.nilable(String),
            name: T.nilable(String),
            receipt_note: T.nilable(String),
            request_options: Dodopayments::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          id:,
          # A locale that the checkout and the customer portal can show.
          #
          # The codes are a copy of the checkout locales. `GET /locales` lists them.
          locale:,
          # The translated description.
          description: nil,
          # The translated name.
          name: nil,
          # The translated receipt note.
          receipt_note: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              id: String,
              locale: Dodopayments::Locale::OrSymbol,
              description: T.nilable(String),
              name: T.nilable(String),
              receipt_note: T.nilable(String),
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

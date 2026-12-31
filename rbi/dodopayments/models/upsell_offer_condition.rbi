# typed: strong

module Dodopayments
  module Models
    # A customer who does not match the condition skips the offer.
    module UpsellOfferCondition
      extend Dodopayments::Internal::Type::Union

      Variants =
        T.type_alias do
          T.any(
            Dodopayments::UpsellOfferCondition::OneClickAvailable,
            Dodopayments::UpsellOfferCondition::CountryIn,
            Dodopayments::UpsellOfferCondition::ProductBoughtIn
          )
        end

      class OneClickAvailable < Dodopayments::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::UpsellOfferCondition::OneClickAvailable,
              Dodopayments::Internal::AnyHash
            )
          end

        sig { returns(Symbol) }
        attr_accessor :kind

        # The customer can pay for the offer with one click.
        sig { returns(T.anything) }
        attr_accessor :params

        # The customer can pay for the offer with one click.
        sig do
          params(params: T.anything, kind: Symbol).returns(T.attached_class)
        end
        def self.new(
          # The customer can pay for the offer with one click.
          params:,
          kind: :one_click_available
        )
        end

        sig { override.returns({ kind: Symbol, params: T.anything }) }
        def to_hash
        end
      end

      class CountryIn < Dodopayments::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::UpsellOfferCondition::CountryIn,
              Dodopayments::Internal::AnyHash
            )
          end

        sig { returns(Symbol) }
        attr_accessor :kind

        # The billing country of the first payment is one of `countries`.
        sig { returns(Dodopayments::UpsellOfferCondition::CountryIn::Params) }
        attr_reader :params

        sig do
          params(
            params:
              Dodopayments::UpsellOfferCondition::CountryIn::Params::OrHash
          ).void
        end
        attr_writer :params

        # The billing country of the first payment is one of `countries`.
        sig do
          params(
            params:
              Dodopayments::UpsellOfferCondition::CountryIn::Params::OrHash,
            kind: Symbol
          ).returns(T.attached_class)
        end
        def self.new(
          # The billing country of the first payment is one of `countries`.
          params:,
          kind: :country_in
        )
        end

        sig do
          override.returns(
            {
              kind: Symbol,
              params: Dodopayments::UpsellOfferCondition::CountryIn::Params
            }
          )
        end
        def to_hash
        end

        class Params < Dodopayments::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Dodopayments::UpsellOfferCondition::CountryIn::Params,
                Dodopayments::Internal::AnyHash
              )
            end

          sig { returns(T::Array[Dodopayments::CountryCode::OrSymbol]) }
          attr_accessor :countries

          # The billing country of the first payment is one of `countries`.
          sig do
            params(
              countries: T::Array[Dodopayments::CountryCode::OrSymbol]
            ).returns(T.attached_class)
          end
          def self.new(countries:)
          end

          sig do
            override.returns(
              { countries: T::Array[Dodopayments::CountryCode::OrSymbol] }
            )
          end
          def to_hash
          end
        end
      end

      class ProductBoughtIn < Dodopayments::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::UpsellOfferCondition::ProductBoughtIn,
              Dodopayments::Internal::AnyHash
            )
          end

        sig { returns(Symbol) }
        attr_accessor :kind

        # The first payment has one of `product_ids`. The funnel trigger must be a
        # collection.
        sig do
          returns(Dodopayments::UpsellOfferCondition::ProductBoughtIn::Params)
        end
        attr_reader :params

        sig do
          params(
            params:
              Dodopayments::UpsellOfferCondition::ProductBoughtIn::Params::OrHash
          ).void
        end
        attr_writer :params

        # The first payment has one of `product_ids`. The funnel trigger must be a
        # collection.
        sig do
          params(
            params:
              Dodopayments::UpsellOfferCondition::ProductBoughtIn::Params::OrHash,
            kind: Symbol
          ).returns(T.attached_class)
        end
        def self.new(
          # The first payment has one of `product_ids`. The funnel trigger must be a
          # collection.
          params:,
          kind: :product_bought_in
        )
        end

        sig do
          override.returns(
            {
              kind: Symbol,
              params:
                Dodopayments::UpsellOfferCondition::ProductBoughtIn::Params
            }
          )
        end
        def to_hash
        end

        class Params < Dodopayments::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Dodopayments::UpsellOfferCondition::ProductBoughtIn::Params,
                Dodopayments::Internal::AnyHash
              )
            end

          sig { returns(T::Array[String]) }
          attr_accessor :product_ids

          # The first payment has one of `product_ids`. The funnel trigger must be a
          # collection.
          sig do
            params(product_ids: T::Array[String]).returns(T.attached_class)
          end
          def self.new(product_ids:)
          end

          sig { override.returns({ product_ids: T::Array[String] }) }
          def to_hash
          end
        end
      end

      sig do
        override.returns(T::Array[Dodopayments::UpsellOfferCondition::Variants])
      end
      def self.variants
      end
    end
  end
end

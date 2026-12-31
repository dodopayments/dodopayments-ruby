# frozen_string_literal: true

module Dodopayments
  module Models
    # A customer who does not match the condition skips the offer.
    module UpsellOfferCondition
      extend Dodopayments::Internal::Type::Union

      discriminator :kind

      # The customer can pay for the offer with one click.
      variant :one_click_available, -> { Dodopayments::UpsellOfferCondition::OneClickAvailable }

      # The billing country of the first payment is one of `countries`.
      variant :country_in, -> { Dodopayments::UpsellOfferCondition::CountryIn }

      # The first payment has one of `product_ids`. The funnel trigger must be a collection.
      variant :product_bought_in, -> { Dodopayments::UpsellOfferCondition::ProductBoughtIn }

      class OneClickAvailable < Dodopayments::Internal::Type::BaseModel
        # @!attribute kind
        #
        #   @return [Symbol, :one_click_available]
        required :kind, const: :one_click_available

        # @!attribute params
        #   The customer can pay for the offer with one click.
        #
        #   @return [Object]
        required :params, Dodopayments::Internal::Type::Unknown

        # @!method initialize(params:, kind: :one_click_available)
        #   The customer can pay for the offer with one click.
        #
        #   @param params [Object] The customer can pay for the offer with one click.
        #
        #   @param kind [Symbol, :one_click_available]
      end

      class CountryIn < Dodopayments::Internal::Type::BaseModel
        # @!attribute kind
        #
        #   @return [Symbol, :country_in]
        required :kind, const: :country_in

        # @!attribute params
        #   The billing country of the first payment is one of `countries`.
        #
        #   @return [Dodopayments::Models::UpsellOfferCondition::CountryIn::Params]
        required :params, -> { Dodopayments::UpsellOfferCondition::CountryIn::Params }

        # @!method initialize(params:, kind: :country_in)
        #   The billing country of the first payment is one of `countries`.
        #
        #   @param params [Dodopayments::Models::UpsellOfferCondition::CountryIn::Params] The billing country of the first payment is one of `countries`.
        #
        #   @param kind [Symbol, :country_in]

        # @see Dodopayments::Models::UpsellOfferCondition::CountryIn#params
        class Params < Dodopayments::Internal::Type::BaseModel
          # @!attribute countries
          #
          #   @return [Array<Symbol, Dodopayments::Models::CountryCode>]
          required :countries, -> { Dodopayments::Internal::Type::ArrayOf[enum: Dodopayments::CountryCode] }

          # @!method initialize(countries:)
          #   The billing country of the first payment is one of `countries`.
          #
          #   @param countries [Array<Symbol, Dodopayments::Models::CountryCode>]
        end
      end

      class ProductBoughtIn < Dodopayments::Internal::Type::BaseModel
        # @!attribute kind
        #
        #   @return [Symbol, :product_bought_in]
        required :kind, const: :product_bought_in

        # @!attribute params
        #   The first payment has one of `product_ids`. The funnel trigger must be a
        #   collection.
        #
        #   @return [Dodopayments::Models::UpsellOfferCondition::ProductBoughtIn::Params]
        required :params, -> { Dodopayments::UpsellOfferCondition::ProductBoughtIn::Params }

        # @!method initialize(params:, kind: :product_bought_in)
        #   Some parameter documentations has been truncated, see
        #   {Dodopayments::Models::UpsellOfferCondition::ProductBoughtIn} for more details.
        #
        #   The first payment has one of `product_ids`. The funnel trigger must be a
        #   collection.
        #
        #   @param params [Dodopayments::Models::UpsellOfferCondition::ProductBoughtIn::Params] The first payment has one of `product_ids`. The funnel trigger must be a collect
        #
        #   @param kind [Symbol, :product_bought_in]

        # @see Dodopayments::Models::UpsellOfferCondition::ProductBoughtIn#params
        class Params < Dodopayments::Internal::Type::BaseModel
          # @!attribute product_ids
          #
          #   @return [Array<String>]
          required :product_ids, Dodopayments::Internal::Type::ArrayOf[String]

          # @!method initialize(product_ids:)
          #   The first payment has one of `product_ids`. The funnel trigger must be a
          #   collection.
          #
          #   @param product_ids [Array<String>]
        end
      end

      # @!method self.variants
      #   @return [Array(Dodopayments::Models::UpsellOfferCondition::OneClickAvailable, Dodopayments::Models::UpsellOfferCondition::CountryIn, Dodopayments::Models::UpsellOfferCondition::ProductBoughtIn)]
    end
  end
end

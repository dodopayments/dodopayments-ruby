# frozen_string_literal: true

module Dodopayments
  module Resources
    class Products
      class Translations
        # Some parameter documentations has been truncated, see
        # {Dodopayments::Models::Products::TranslationUpdateParams} for more details.
        #
        # Creates or replaces the translation of one locale. The response is 201 for a new
        # locale and 200 for a replaced locale.
        #
        # @overload update(locale, id:, description: nil, name: nil, receipt_note: nil, request_options: {})
        #
        # @param locale [Symbol, Dodopayments::Models::Locale] Path param: A locale that the checkout and the customer portal can show.
        #
        # @param id [String] Path param: Product Id
        #
        # @param description [String, nil] Body param: The translated description.
        #
        # @param name [String, nil] Body param: The translated name.
        #
        # @param receipt_note [String, nil] Body param: The translated receipt note.
        #
        # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Dodopayments::Models::Products::ProductTranslation]
        #
        # @see Dodopayments::Models::Products::TranslationUpdateParams
        def update(locale, params)
          parsed, options = Dodopayments::Products::TranslationUpdateParams.dump_request(params)
          id =
            parsed.delete(:id) do
              raise ArgumentError.new("missing required path argument #{_1}")
            end
          @client.request(
            method: :put,
            path: ["products/%1$s/translations/%2$s", id, locale],
            body: parsed,
            model: Dodopayments::Products::ProductTranslation,
            options: options
          )
        end

        # Some parameter documentations has been truncated, see
        # {Dodopayments::Models::Products::TranslationListParams} for more details.
        #
        # Lists the translations, for all the locales or for the locales of the filter.
        #
        # @overload list(id, locale: nil, request_options: {})
        #
        # @param id [String] Product Id
        #
        # @param locale [Array<String>] Returns only these locales, for example `?locale=fr&locale=de`. With no value, t
        #
        # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Dodopayments::Models::Products::ProductTranslationsListResponse]
        #
        # @see Dodopayments::Models::Products::TranslationListParams
        def list(id, params = {})
          parsed, options = Dodopayments::Products::TranslationListParams.dump_request(params)
          query = Dodopayments::Internal::Util.encode_query_params(parsed)
          @client.request(
            method: :get,
            path: ["products/%1$s/translations", id],
            query: query,
            model: Dodopayments::Products::ProductTranslationsListResponse,
            options: options
          )
        end

        # Some parameter documentations has been truncated, see
        # {Dodopayments::Models::Products::TranslationDeleteParams} for more details.
        #
        # Deletes the translation of one locale.
        #
        # @overload delete(locale, id:, request_options: {})
        #
        # @param locale [Symbol, Dodopayments::Models::Locale] A locale that the checkout and the customer portal can show.
        #
        # @param id [String] Product Id
        #
        # @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [nil]
        #
        # @see Dodopayments::Models::Products::TranslationDeleteParams
        def delete(locale, params)
          parsed, options = Dodopayments::Products::TranslationDeleteParams.dump_request(params)
          id =
            parsed.delete(:id) do
              raise ArgumentError.new("missing required path argument #{_1}")
            end
          @client.request(
            method: :delete,
            path: ["products/%1$s/translations/%2$s", id, locale],
            model: NilClass,
            options: options
          )
        end

        # @api private
        #
        # @param client [Dodopayments::Client]
        def initialize(client:)
          @client = client
        end
      end
    end
  end
end

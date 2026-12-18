# typed: strong

module Dodopayments
  module Resources
    class Addons
      sig { returns(Dodopayments::Resources::Addons::Translations) }
      attr_reader :translations

      sig do
        params(
          currency: Dodopayments::Currency::OrSymbol,
          name: String,
          tax_category: Dodopayments::TaxCategory::OrSymbol,
          description: T.nilable(String),
          max_quantity: T.nilable(Integer),
          min_quantity: Integer,
          price: T.nilable(Integer),
          price_tiers:
            T.nilable(T::Array[Dodopayments::AddonPriceTier::OrHash]),
          pricing_model: Dodopayments::AddonPricingModel::OrSymbol,
          trial_billing: Dodopayments::AddonTrialBilling::OrSymbol,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::AddonResponse)
      end
      def create(
        # The currency of the Addon
        currency:,
        # Name of the Addon
        name:,
        # Tax category applied to this Addon
        tax_category:,
        # Optional description of the Addon
        description: nil,
        # The maximum quantity of the addon for each unit of the product. It must be equal
        # to or more than `min_quantity`, and 1 or more. Omit it for no limit.
        max_quantity: nil,
        # The minimum quantity of the addon for each unit of the product. A value of 1 or
        # more makes the addon required. The default is 0.
        min_quantity: nil,
        # The unit price of a flat addon. It is necessary for the flat pricing model. For
        # the volume and graduated pricing models, the server stores the first tier price.
        price: nil,
        # The tiers of a volume or a graduated addon: 2 to 20 tiers. The first tier starts
        # at 1. Each next tier starts at the max of the previous tier plus 1. Only the
        # last tier has a null max. A volume tier needs a unit_price of 1 or more. A
        # graduated tier can have a unit_price of 0, but not all tiers.
        price_tiers: nil,
        # The pricing model of the addon. The default is `flat`.
        pricing_model: nil,
        # When the addon bills in a trial of its subscription. `at_trial_end` (the
        # default) bills it with the plan at the trial end. `upfront` charges it at signup
        # and at each change in the trial, for the time until the trial end.
        trial_billing: nil,
        request_options: {}
      )
      end

      sig do
        params(
          id: String,
          locale: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::AddonResponse)
      end
      def retrieve(
        # Addon Id
        id,
        # Shows the translated name, description and unit of the catalog entities in this
        # locale. The value must be a code from `GET /locales`, for example `fr`. A field
        # with no translation, an unknown code, or no code shows the base text.
        #
        # Do not send a text from a localized response back in a create or update request.
        # The base text then changes to the translated text.
        locale: nil,
        request_options: {}
      )
      end

      sig do
        params(
          id: String,
          currency: T.nilable(Dodopayments::Currency::OrSymbol),
          description: T.nilable(String),
          image_id: T.nilable(String),
          max_quantity: T.nilable(Integer),
          min_quantity: T.nilable(Integer),
          name: T.nilable(String),
          price: T.nilable(Integer),
          price_tiers:
            T.nilable(T::Array[Dodopayments::AddonPriceTier::OrHash]),
          pricing_model: T.nilable(Dodopayments::AddonPricingModel::OrSymbol),
          tax_category: T.nilable(Dodopayments::TaxCategory::OrSymbol),
          trial_billing: T.nilable(Dodopayments::AddonTrialBilling::OrSymbol),
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::AddonResponse)
      end
      def update(
        # Addon Id
        id,
        # The currency of the Addon
        currency: nil,
        # Description of the Addon, optional and must be at most 1000 characters.
        description: nil,
        # Addon image id after its uploaded to S3. Pass `null` to remove the existing
        # image, omit to keep it unchanged.
        image_id: nil,
        # The maximum quantity of the addon for each unit of the product. Pass `null` to
        # remove the limit, omit to keep it unchanged. Current subscriptions do not
        # change.
        max_quantity: nil,
        # The minimum quantity of the addon for each unit of the product. A value of 1 or
        # more makes the addon required. Omit it to keep the current value. Current
        # subscriptions do not change.
        min_quantity: nil,
        # Name of the Addon, optional and must be at most 100 characters.
        name: nil,
        # The unit price of a flat addon. For the volume and graduated pricing models, the
        # server stores the first tier price.
        price: nil,
        # The tiers of a volume or a graduated addon. Omit them to keep the current tiers.
        # A change to the flat pricing model removes the tiers.
        price_tiers: nil,
        # The pricing model of the addon. Omit it to keep the current model. A change
        # applies to new carts and later changes, not to renewals.
        pricing_model: nil,
        # Tax category of the Addon.
        tax_category: nil,
        # When the addon bills in a trial of its subscription. Omit it to keep the current
        # value. A change applies to new signups and later changes, not to complete
        # charges.
        trial_billing: nil,
        request_options: {}
      )
      end

      sig do
        params(
          archived: T::Boolean,
          locale: String,
          page_number: Integer,
          page_size: Integer,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(
          Dodopayments::Internal::DefaultPageNumberPagination[
            Dodopayments::AddonResponse
          ]
        )
      end
      def list(
        # List archived addons. The default is false.
        archived: nil,
        # Shows the translated name, description and unit of the catalog entities in this
        # locale. The value must be a code from `GET /locales`, for example `fr`. A field
        # with no translation, an unknown code, or no code shows the base text.
        #
        # Do not send a text from a localized response back in a create or update request.
        # The base text then changes to the translated text.
        locale: nil,
        # Page number default is 0
        page_number: nil,
        # Page size default is 10 max is 100
        page_size: nil,
        request_options: {}
      )
      end

      sig do
        params(
          id: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).void
      end
      def delete(
        # Addon Id
        id,
        request_options: {}
      )
      end

      sig do
        params(
          id: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).void
      end
      def unarchive(
        # Addon Id
        id,
        request_options: {}
      )
      end

      sig do
        params(
          id: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(Dodopayments::Models::AddonUpdateImagesResponse)
      end
      def update_images(
        # Addon Id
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

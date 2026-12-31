# frozen_string_literal: true

module Dodopayments
  module Models
    class CheckoutSessionCustomization < Dodopayments::Internal::Type::BaseModel
      # @!attribute checkout_variant
      #   Which checkout the buyer sees. `express` always uses the single-page checkout,
      #   whatever the value of `feature_flags.single_page`.
      #
      #   Default is `standard`
      #
      #   @return [Symbol, Dodopayments::Models::CheckoutSessionCustomization::CheckoutVariant, nil]
      optional :checkout_variant, enum: -> { Dodopayments::CheckoutSessionCustomization::CheckoutVariant }

      # @!attribute force_language
      #   Force the checkout interface to render in a specific language (e.g. `en`, `es`)
      #
      #   @return [String, nil]
      optional :force_language, String, nil?: true

      # @!attribute google_pay_button_style
      #   How the Google Pay button looks in a single-page checkout. `logo_only` hides the
      #   saved cards that Google can show on the button. It does not change the payment.
      #
      #   Default is `standard`
      #
      #   @return [Symbol, Dodopayments::Models::CheckoutSessionCustomization::GooglePayButtonStyle, nil]
      optional :google_pay_button_style,
               enum: -> { Dodopayments::CheckoutSessionCustomization::GooglePayButtonStyle }

      # @!attribute payment_method_layout
      #   How a single-page checkout shows the payment methods. Set it only with
      #   `feature_flags.single_page: true`. Otherwise, Dodo Payments can ignore it or
      #   refuse the request.
      #
      #   If you do not set it, Dodo Payments selects the layout.
      #
      #   @return [Symbol, Dodopayments::Models::CheckoutSessionCustomization::PaymentMethodLayout, nil]
      optional :payment_method_layout,
               enum: -> { Dodopayments::CheckoutSessionCustomization::PaymentMethodLayout },
               nil?: true

      # @!attribute show_inline_discount_input
      #   Show a discount code field in an inline single-page checkout. Inline checkouts
      #   have no order summary, so the field is off unless you enable it here. It has no
      #   effect when `feature_flags.allow_discount_code` is false, or outside an inline
      #   single-page checkout.
      #
      #   Default is false
      #
      #   @return [Boolean, nil]
      optional :show_inline_discount_input, Dodopayments::Internal::Type::Boolean

      # @!attribute show_non_express_payment_methods
      #   Show the payment methods that are not express (wallet) methods in an express
      #   checkout. It has no effect when `checkout_variant` is `standard`.
      #
      #   Default is true
      #
      #   @return [Boolean, nil]
      optional :show_non_express_payment_methods, Dodopayments::Internal::Type::Boolean

      # @!attribute show_on_demand_tag
      #   Show on demand tag
      #
      #   This field has no effect, because the checkout does not show the on-demand tag.
      #
      #   Default is true
      #
      #   @return [Boolean, nil]
      optional :show_on_demand_tag, Dodopayments::Internal::Type::Boolean

      # @!attribute show_order_details
      #   Show order details by default
      #
      #   Default is true
      #
      #   @return [Boolean, nil]
      optional :show_order_details, Dodopayments::Internal::Type::Boolean

      # @!attribute theme
      #   Theme of the page (determines which mode - light/dark/system - to use)
      #
      #   If not provided, uses the business-configured theme from business_themes table.
      #
      #   @return [Symbol, Dodopayments::Models::CheckoutSessionCustomization::Theme, nil]
      optional :theme, enum: -> { Dodopayments::CheckoutSessionCustomization::Theme }, nil?: true

      # @!attribute theme_config
      #   Optional custom theme configuration with colors for light and dark modes
      #
      #   @return [Dodopayments::Models::ThemeConfig, nil]
      optional :theme_config, -> { Dodopayments::ThemeConfig }, nil?: true

      # @!method initialize(checkout_variant: nil, force_language: nil, google_pay_button_style: nil, payment_method_layout: nil, show_inline_discount_input: nil, show_non_express_payment_methods: nil, show_on_demand_tag: nil, show_order_details: nil, theme: nil, theme_config: nil)
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::CheckoutSessionCustomization} for more details.
      #
      #   @param checkout_variant [Symbol, Dodopayments::Models::CheckoutSessionCustomization::CheckoutVariant] Which checkout the buyer sees. `express` always uses the single-page checkout,
      #
      #   @param force_language [String, nil] Force the checkout interface to render in a specific language (e.g. `en`, `es`)
      #
      #   @param google_pay_button_style [Symbol, Dodopayments::Models::CheckoutSessionCustomization::GooglePayButtonStyle] How the Google Pay button looks in a single-page checkout. `logo_only` hides the
      #
      #   @param payment_method_layout [Symbol, Dodopayments::Models::CheckoutSessionCustomization::PaymentMethodLayout, nil] How a single-page checkout shows the payment methods. Set it only with
      #
      #   @param show_inline_discount_input [Boolean] Show a discount code field in an inline single-page checkout. Inline checkouts
      #
      #   @param show_non_express_payment_methods [Boolean] Show the payment methods that are not express (wallet) methods in an express
      #
      #   @param show_on_demand_tag [Boolean] Show on demand tag
      #
      #   @param show_order_details [Boolean] Show order details by default
      #
      #   @param theme [Symbol, Dodopayments::Models::CheckoutSessionCustomization::Theme, nil] Theme of the page (determines which mode - light/dark/system - to use)
      #
      #   @param theme_config [Dodopayments::Models::ThemeConfig, nil] Optional custom theme configuration with colors for light and dark modes

      # Which checkout the buyer sees. `express` always uses the single-page checkout,
      # whatever the value of `feature_flags.single_page`.
      #
      # Default is `standard`
      #
      # @see Dodopayments::Models::CheckoutSessionCustomization#checkout_variant
      module CheckoutVariant
        extend Dodopayments::Internal::Type::Enum

        STANDARD = :standard
        EXPRESS = :express

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # How the Google Pay button looks in a single-page checkout. `logo_only` hides the
      # saved cards that Google can show on the button. It does not change the payment.
      #
      # Default is `standard`
      #
      # @see Dodopayments::Models::CheckoutSessionCustomization#google_pay_button_style
      module GooglePayButtonStyle
        extend Dodopayments::Internal::Type::Enum

        STANDARD = :standard
        LOGO_ONLY = :logo_only

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # How a single-page checkout shows the payment methods. Set it only with
      # `feature_flags.single_page: true`. Otherwise, Dodo Payments can ignore it or
      # refuse the request.
      #
      # If you do not set it, Dodo Payments selects the layout.
      #
      # @see Dodopayments::Models::CheckoutSessionCustomization#payment_method_layout
      module PaymentMethodLayout
        extend Dodopayments::Internal::Type::Enum

        ACCORDION = :accordion
        TABS = :tabs

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # Theme of the page (determines which mode - light/dark/system - to use)
      #
      # If not provided, uses the business-configured theme from business_themes table.
      #
      # @see Dodopayments::Models::CheckoutSessionCustomization#theme
      module Theme
        extend Dodopayments::Internal::Type::Enum

        DARK = :dark
        LIGHT = :light
        SYSTEM = :system

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end

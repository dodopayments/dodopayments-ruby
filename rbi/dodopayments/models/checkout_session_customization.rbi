# typed: strong

module Dodopayments
  module Models
    class CheckoutSessionCustomization < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::CheckoutSessionCustomization,
            Dodopayments::Internal::AnyHash
          )
        end

      # Which checkout the buyer sees. `express` always uses the single-page checkout,
      # whatever the value of `feature_flags.single_page`.
      #
      # Default is `standard`
      sig do
        returns(
          T.nilable(
            Dodopayments::CheckoutSessionCustomization::CheckoutVariant::OrSymbol
          )
        )
      end
      attr_reader :checkout_variant

      sig do
        params(
          checkout_variant:
            Dodopayments::CheckoutSessionCustomization::CheckoutVariant::OrSymbol
        ).void
      end
      attr_writer :checkout_variant

      # Force the checkout interface to render in a specific language (e.g. `en`, `es`)
      sig { returns(T.nilable(String)) }
      attr_accessor :force_language

      # How the Google Pay button looks in a single-page checkout. `logo_only` hides the
      # saved cards that Google can show on the button. It does not change the payment.
      #
      # Default is `standard`
      sig do
        returns(
          T.nilable(
            Dodopayments::CheckoutSessionCustomization::GooglePayButtonStyle::OrSymbol
          )
        )
      end
      attr_reader :google_pay_button_style

      sig do
        params(
          google_pay_button_style:
            Dodopayments::CheckoutSessionCustomization::GooglePayButtonStyle::OrSymbol
        ).void
      end
      attr_writer :google_pay_button_style

      # How a single-page checkout shows the payment methods. Set it only with
      # `feature_flags.single_page: true`. Otherwise, Dodo Payments can ignore it or
      # refuse the request.
      #
      # If you do not set it, Dodo Payments selects the layout.
      sig do
        returns(
          T.nilable(
            Dodopayments::CheckoutSessionCustomization::PaymentMethodLayout::OrSymbol
          )
        )
      end
      attr_accessor :payment_method_layout

      # Show a discount code field in an inline single-page checkout. Inline checkouts
      # have no order summary, so the field is off unless you enable it here. It has no
      # effect when `feature_flags.allow_discount_code` is false, or outside an inline
      # single-page checkout.
      #
      # Default is false
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :show_inline_discount_input

      sig { params(show_inline_discount_input: T::Boolean).void }
      attr_writer :show_inline_discount_input

      # Show the payment methods that are not express (wallet) methods in an express
      # checkout. It has no effect when `checkout_variant` is `standard`.
      #
      # Default is true
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :show_non_express_payment_methods

      sig { params(show_non_express_payment_methods: T::Boolean).void }
      attr_writer :show_non_express_payment_methods

      # Show on demand tag
      #
      # This field has no effect, because the checkout does not show the on-demand tag.
      #
      # Default is true
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :show_on_demand_tag

      sig { params(show_on_demand_tag: T::Boolean).void }
      attr_writer :show_on_demand_tag

      # Show order details by default
      #
      # Default is true
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :show_order_details

      sig { params(show_order_details: T::Boolean).void }
      attr_writer :show_order_details

      # Theme of the page (determines which mode - light/dark/system - to use)
      #
      # If not provided, uses the business-configured theme from business_themes table.
      sig do
        returns(
          T.nilable(Dodopayments::CheckoutSessionCustomization::Theme::OrSymbol)
        )
      end
      attr_accessor :theme

      # Optional custom theme configuration with colors for light and dark modes
      sig { returns(T.nilable(Dodopayments::ThemeConfig)) }
      attr_reader :theme_config

      sig do
        params(theme_config: T.nilable(Dodopayments::ThemeConfig::OrHash)).void
      end
      attr_writer :theme_config

      sig do
        params(
          checkout_variant:
            Dodopayments::CheckoutSessionCustomization::CheckoutVariant::OrSymbol,
          force_language: T.nilable(String),
          google_pay_button_style:
            Dodopayments::CheckoutSessionCustomization::GooglePayButtonStyle::OrSymbol,
          payment_method_layout:
            T.nilable(
              Dodopayments::CheckoutSessionCustomization::PaymentMethodLayout::OrSymbol
            ),
          show_inline_discount_input: T::Boolean,
          show_non_express_payment_methods: T::Boolean,
          show_on_demand_tag: T::Boolean,
          show_order_details: T::Boolean,
          theme:
            T.nilable(
              Dodopayments::CheckoutSessionCustomization::Theme::OrSymbol
            ),
          theme_config: T.nilable(Dodopayments::ThemeConfig::OrHash)
        ).returns(T.attached_class)
      end
      def self.new(
        # Which checkout the buyer sees. `express` always uses the single-page checkout,
        # whatever the value of `feature_flags.single_page`.
        #
        # Default is `standard`
        checkout_variant: nil,
        # Force the checkout interface to render in a specific language (e.g. `en`, `es`)
        force_language: nil,
        # How the Google Pay button looks in a single-page checkout. `logo_only` hides the
        # saved cards that Google can show on the button. It does not change the payment.
        #
        # Default is `standard`
        google_pay_button_style: nil,
        # How a single-page checkout shows the payment methods. Set it only with
        # `feature_flags.single_page: true`. Otherwise, Dodo Payments can ignore it or
        # refuse the request.
        #
        # If you do not set it, Dodo Payments selects the layout.
        payment_method_layout: nil,
        # Show a discount code field in an inline single-page checkout. Inline checkouts
        # have no order summary, so the field is off unless you enable it here. It has no
        # effect when `feature_flags.allow_discount_code` is false, or outside an inline
        # single-page checkout.
        #
        # Default is false
        show_inline_discount_input: nil,
        # Show the payment methods that are not express (wallet) methods in an express
        # checkout. It has no effect when `checkout_variant` is `standard`.
        #
        # Default is true
        show_non_express_payment_methods: nil,
        # Show on demand tag
        #
        # This field has no effect, because the checkout does not show the on-demand tag.
        #
        # Default is true
        show_on_demand_tag: nil,
        # Show order details by default
        #
        # Default is true
        show_order_details: nil,
        # Theme of the page (determines which mode - light/dark/system - to use)
        #
        # If not provided, uses the business-configured theme from business_themes table.
        theme: nil,
        # Optional custom theme configuration with colors for light and dark modes
        theme_config: nil
      )
      end

      sig do
        override.returns(
          {
            checkout_variant:
              Dodopayments::CheckoutSessionCustomization::CheckoutVariant::OrSymbol,
            force_language: T.nilable(String),
            google_pay_button_style:
              Dodopayments::CheckoutSessionCustomization::GooglePayButtonStyle::OrSymbol,
            payment_method_layout:
              T.nilable(
                Dodopayments::CheckoutSessionCustomization::PaymentMethodLayout::OrSymbol
              ),
            show_inline_discount_input: T::Boolean,
            show_non_express_payment_methods: T::Boolean,
            show_on_demand_tag: T::Boolean,
            show_order_details: T::Boolean,
            theme:
              T.nilable(
                Dodopayments::CheckoutSessionCustomization::Theme::OrSymbol
              ),
            theme_config: T.nilable(Dodopayments::ThemeConfig)
          }
        )
      end
      def to_hash
      end

      # Which checkout the buyer sees. `express` always uses the single-page checkout,
      # whatever the value of `feature_flags.single_page`.
      #
      # Default is `standard`
      module CheckoutVariant
        extend Dodopayments::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(
              Symbol,
              Dodopayments::CheckoutSessionCustomization::CheckoutVariant
            )
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        STANDARD =
          T.let(
            :standard,
            Dodopayments::CheckoutSessionCustomization::CheckoutVariant::TaggedSymbol
          )
        EXPRESS =
          T.let(
            :express,
            Dodopayments::CheckoutSessionCustomization::CheckoutVariant::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Dodopayments::CheckoutSessionCustomization::CheckoutVariant::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      # How the Google Pay button looks in a single-page checkout. `logo_only` hides the
      # saved cards that Google can show on the button. It does not change the payment.
      #
      # Default is `standard`
      module GooglePayButtonStyle
        extend Dodopayments::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(
              Symbol,
              Dodopayments::CheckoutSessionCustomization::GooglePayButtonStyle
            )
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        STANDARD =
          T.let(
            :standard,
            Dodopayments::CheckoutSessionCustomization::GooglePayButtonStyle::TaggedSymbol
          )
        LOGO_ONLY =
          T.let(
            :logo_only,
            Dodopayments::CheckoutSessionCustomization::GooglePayButtonStyle::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Dodopayments::CheckoutSessionCustomization::GooglePayButtonStyle::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      # How a single-page checkout shows the payment methods. Set it only with
      # `feature_flags.single_page: true`. Otherwise, Dodo Payments can ignore it or
      # refuse the request.
      #
      # If you do not set it, Dodo Payments selects the layout.
      module PaymentMethodLayout
        extend Dodopayments::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(
              Symbol,
              Dodopayments::CheckoutSessionCustomization::PaymentMethodLayout
            )
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        ACCORDION =
          T.let(
            :accordion,
            Dodopayments::CheckoutSessionCustomization::PaymentMethodLayout::TaggedSymbol
          )
        TABS =
          T.let(
            :tabs,
            Dodopayments::CheckoutSessionCustomization::PaymentMethodLayout::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Dodopayments::CheckoutSessionCustomization::PaymentMethodLayout::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      # Theme of the page (determines which mode - light/dark/system - to use)
      #
      # If not provided, uses the business-configured theme from business_themes table.
      module Theme
        extend Dodopayments::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Dodopayments::CheckoutSessionCustomization::Theme)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        DARK =
          T.let(
            :dark,
            Dodopayments::CheckoutSessionCustomization::Theme::TaggedSymbol
          )
        LIGHT =
          T.let(
            :light,
            Dodopayments::CheckoutSessionCustomization::Theme::TaggedSymbol
          )
        SYSTEM =
          T.let(
            :system,
            Dodopayments::CheckoutSessionCustomization::Theme::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Dodopayments::CheckoutSessionCustomization::Theme::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end
    end
  end
end

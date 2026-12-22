# typed: strong

module Dodopayments
  module Models
    class CheckoutSessionExpiredWebhookEvent < Dodopayments::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::CheckoutSessionExpiredWebhookEvent,
            Dodopayments::Internal::AnyHash
          )
        end

      # The business identifier
      sig { returns(String) }
      attr_accessor :business_id

      # The webhook payload of a checkout session. It has no phone number and no tax ID.
      sig { returns(Dodopayments::CheckoutSessionExpiredWebhookEvent::Data) }
      attr_reader :data

      sig do
        params(
          data: Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::OrHash
        ).void
      end
      attr_writer :data

      # The timestamp of when the event occurred
      sig { returns(Time) }
      attr_accessor :timestamp

      # The event type
      sig { returns(Symbol) }
      attr_accessor :type

      sig do
        params(
          business_id: String,
          data: Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::OrHash,
          timestamp: Time,
          type: Symbol
        ).returns(T.attached_class)
      end
      def self.new(
        # The business identifier
        business_id:,
        # The webhook payload of a checkout session. It has no phone number and no tax ID.
        data:,
        # The timestamp of when the event occurred
        timestamp:,
        # The event type
        type: :"checkout_session.expired"
      )
      end

      sig do
        override.returns(
          {
            business_id: String,
            data: Dodopayments::CheckoutSessionExpiredWebhookEvent::Data,
            timestamp: Time,
            type: Symbol
          }
        )
      end
      def to_hash
      end

      class Data < Dodopayments::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Dodopayments::CheckoutSessionExpiredWebhookEvent::Data,
              Dodopayments::Internal::AnyHash
            )
          end

        sig do
          returns(
            Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::BillingAddress
          )
        end
        attr_reader :billing_address

        sig do
          params(
            billing_address:
              Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::BillingAddress::OrHash
          ).void
        end
        attr_writer :billing_address

        sig { returns(String) }
        attr_accessor :checkout_session_id

        sig { returns(Time) }
        attr_accessor :created_at

        sig { returns(T::Array[String]) }
        attr_accessor :discount_codes

        sig { returns(Time) }
        attr_accessor :expires_at

        # The source of a checkout session.
        sig do
          returns(
            Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::Origin::TaggedSymbol
          )
        end
        attr_accessor :origin

        sig do
          returns(
            T::Array[
              Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::ProductCart
            ]
          )
        end
        attr_accessor :product_cart

        sig do
          returns(
            Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::SessionType::TaggedSymbol
          )
        end
        attr_accessor :session_type

        # The state of a checkout session for a webhook.
        sig do
          returns(
            Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::Status::TaggedSymbol
          )
        end
        attr_accessor :status

        sig { returns(Time) }
        attr_accessor :updated_at

        sig { returns(T.nilable(Dodopayments::Currency::TaggedSymbol)) }
        attr_accessor :billing_currency

        # The email that the buyer entered, else the email that the merchant set.
        sig { returns(T.nilable(String)) }
        attr_accessor :customer_email

        sig { returns(T.nilable(String)) }
        attr_accessor :customer_id

        # The name that the buyer entered, else the name that the merchant set.
        sig { returns(T.nilable(String)) }
        attr_accessor :customer_name

        sig { returns(T.nilable(T.anything)) }
        attr_reader :metadata

        sig { params(metadata: T.anything).void }
        attr_writer :metadata

        # The payment that decides the outcome of the session: a succeeded payment, else
        # the newest attempt.
        sig { returns(T.nilable(String)) }
        attr_accessor :payment_id

        sig { returns(T.nilable(Dodopayments::IntentStatus::TaggedSymbol)) }
        attr_accessor :payment_status

        # The webhook payload of a checkout session. It has no phone number and no tax ID.
        sig do
          params(
            billing_address:
              Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::BillingAddress::OrHash,
            checkout_session_id: String,
            created_at: Time,
            discount_codes: T::Array[String],
            expires_at: Time,
            origin:
              Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::Origin::OrSymbol,
            product_cart:
              T::Array[
                Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::ProductCart::OrHash
              ],
            session_type:
              Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::SessionType::OrSymbol,
            status:
              Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::Status::OrSymbol,
            updated_at: Time,
            billing_currency: T.nilable(Dodopayments::Currency::OrSymbol),
            customer_email: T.nilable(String),
            customer_id: T.nilable(String),
            customer_name: T.nilable(String),
            metadata: T.anything,
            payment_id: T.nilable(String),
            payment_status: T.nilable(Dodopayments::IntentStatus::OrSymbol)
          ).returns(T.attached_class)
        end
        def self.new(
          billing_address:,
          checkout_session_id:,
          created_at:,
          discount_codes:,
          expires_at:,
          # The source of a checkout session.
          origin:,
          product_cart:,
          session_type:,
          # The state of a checkout session for a webhook.
          status:,
          updated_at:,
          billing_currency: nil,
          # The email that the buyer entered, else the email that the merchant set.
          customer_email: nil,
          customer_id: nil,
          # The name that the buyer entered, else the name that the merchant set.
          customer_name: nil,
          metadata: nil,
          # The payment that decides the outcome of the session: a succeeded payment, else
          # the newest attempt.
          payment_id: nil,
          payment_status: nil
        )
        end

        sig do
          override.returns(
            {
              billing_address:
                Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::BillingAddress,
              checkout_session_id: String,
              created_at: Time,
              discount_codes: T::Array[String],
              expires_at: Time,
              origin:
                Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::Origin::TaggedSymbol,
              product_cart:
                T::Array[
                  Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::ProductCart
                ],
              session_type:
                Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::SessionType::TaggedSymbol,
              status:
                Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::Status::TaggedSymbol,
              updated_at: Time,
              billing_currency: T.nilable(Dodopayments::Currency::TaggedSymbol),
              customer_email: T.nilable(String),
              customer_id: T.nilable(String),
              customer_name: T.nilable(String),
              metadata: T.anything,
              payment_id: T.nilable(String),
              payment_status:
                T.nilable(Dodopayments::IntentStatus::TaggedSymbol)
            }
          )
        end
        def to_hash
        end

        class BillingAddress < Dodopayments::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::BillingAddress,
                Dodopayments::Internal::AnyHash
              )
            end

          sig { returns(T.nilable(String)) }
          attr_accessor :city

          # ISO country code alpha2 variant
          sig { returns(T.nilable(Dodopayments::CountryCode::TaggedSymbol)) }
          attr_accessor :country

          sig { returns(T.nilable(String)) }
          attr_accessor :state

          sig { returns(T.nilable(String)) }
          attr_accessor :street

          sig { returns(T.nilable(String)) }
          attr_accessor :zipcode

          sig do
            params(
              city: T.nilable(String),
              country: T.nilable(Dodopayments::CountryCode::OrSymbol),
              state: T.nilable(String),
              street: T.nilable(String),
              zipcode: T.nilable(String)
            ).returns(T.attached_class)
          end
          def self.new(
            city: nil,
            # ISO country code alpha2 variant
            country: nil,
            state: nil,
            street: nil,
            zipcode: nil
          )
          end

          sig do
            override.returns(
              {
                city: T.nilable(String),
                country: T.nilable(Dodopayments::CountryCode::TaggedSymbol),
                state: T.nilable(String),
                street: T.nilable(String),
                zipcode: T.nilable(String)
              }
            )
          end
          def to_hash
          end
        end

        # The source of a checkout session.
        module Origin
          extend Dodopayments::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::Origin
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          MERCHANT =
            T.let(
              :merchant,
              Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::Origin::TaggedSymbol
            )
          RECOVERY =
            T.let(
              :recovery,
              Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::Origin::TaggedSymbol
            )
          DUNNING =
            T.let(
              :dunning,
              Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::Origin::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::Origin::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        class ProductCart < Dodopayments::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::ProductCart,
                Dodopayments::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :product_id

          sig { returns(Integer) }
          attr_accessor :quantity

          # The amount that the merchant set for a pay-what-you-want product.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :amount

          # One product line of a checkout session.
          sig do
            params(
              product_id: String,
              quantity: Integer,
              amount: T.nilable(Integer)
            ).returns(T.attached_class)
          end
          def self.new(
            product_id:,
            quantity:,
            # The amount that the merchant set for a pay-what-you-want product.
            amount: nil
          )
          end

          sig do
            override.returns(
              {
                product_id: String,
                quantity: Integer,
                amount: T.nilable(Integer)
              }
            )
          end
          def to_hash
          end
        end

        module SessionType
          extend Dodopayments::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::SessionType
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          ONE_TIME =
            T.let(
              :one_time,
              Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::SessionType::TaggedSymbol
            )
          SUBSCRIPTION =
            T.let(
              :subscription,
              Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::SessionType::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::SessionType::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        # The state of a checkout session for a webhook.
        module Status
          extend Dodopayments::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::Status
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          OPEN =
            T.let(
              :open,
              Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::Status::TaggedSymbol
            )
          PAID =
            T.let(
              :paid,
              Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::Status::TaggedSymbol
            )
          EXPIRED =
            T.let(
              :expired,
              Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::Status::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Dodopayments::CheckoutSessionExpiredWebhookEvent::Data::Status::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end

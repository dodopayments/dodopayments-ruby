# typed: strong

module Dodopayments
  module Models
    class SubscriptionListParams < Dodopayments::Internal::Type::BaseModel
      extend Dodopayments::Internal::Type::RequestParameters::Converter
      include Dodopayments::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::SubscriptionListParams,
            Dodopayments::Internal::AnyHash
          )
        end

      # Filter by the billing country. Each subscription in the list has one of these
      # countries.
      sig do
        returns(
          T.nilable(
            T::Array[
              Dodopayments::SubscriptionListParams::BillingCountry::OrSymbol
            ]
          )
        )
      end
      attr_reader :billing_country

      sig do
        params(
          billing_country:
            T::Array[
              Dodopayments::SubscriptionListParams::BillingCountry::OrSymbol
            ]
        ).void
      end
      attr_writer :billing_country

      # filter by Brand id
      sig { returns(T.nilable(String)) }
      attr_reader :brand_id

      sig { params(brand_id: String).void }
      attr_writer :brand_id

      # Filter by cancel_at_next_billing_date (subscriptions scheduled for cancellation)
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :cancel_at_next_billing_date

      sig { params(cancel_at_next_billing_date: T::Boolean).void }
      attr_writer :cancel_at_next_billing_date

      # Get events after this created time
      sig { returns(T.nilable(Time)) }
      attr_reader :created_at_gte

      sig { params(created_at_gte: Time).void }
      attr_writer :created_at_gte

      # Get events created before this time
      sig { returns(T.nilable(Time)) }
      attr_reader :created_at_lte

      sig { params(created_at_lte: Time).void }
      attr_writer :created_at_lte

      # Filter by currency
      sig do
        returns(
          T.nilable(Dodopayments::SubscriptionListParams::Currency::OrSymbol)
        )
      end
      attr_reader :currency

      sig do
        params(
          currency: Dodopayments::SubscriptionListParams::Currency::OrSymbol
        ).void
      end
      attr_writer :currency

      # Filter by customer id
      sig { returns(T.nilable(String)) }
      attr_reader :customer_id

      sig { params(customer_id: String).void }
      attr_writer :customer_id

      # Filter by the trial. `true` gives the subscriptions with a trial that runs now:
      # `status` is `active` and `trial_end` is after the current time. `false` gives
      # all other subscriptions. For a business with a very large number of
      # subscriptions, `false` can use all of the time of a list query. Then add a
      # filter, for example `created_at_gte`.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :in_trial

      sig { params(in_trial: T::Boolean).void }
      attr_writer :in_trial

      # Shows the translated name, description and unit of the catalog entities in this
      # locale. The value must be a code from `GET /locales`, for example `fr`. A field
      # with no translation, an unknown code, or no code shows the base text.
      #
      # Do not send a text from a localized response back in a create or update request.
      # The base text then changes to the translated text.
      sig { returns(T.nilable(String)) }
      attr_reader :locale

      sig { params(locale: String).void }
      attr_writer :locale

      # Get the subscriptions with a next billing date at or after this time
      sig { returns(T.nilable(Time)) }
      attr_reader :next_billing_date_gte

      sig { params(next_billing_date_gte: Time).void }
      attr_writer :next_billing_date_gte

      # Get the subscriptions with a next billing date at or before this time
      sig { returns(T.nilable(Time)) }
      attr_reader :next_billing_date_lte

      sig { params(next_billing_date_lte: Time).void }
      attr_writer :next_billing_date_lte

      # Page number default is 0
      sig { returns(T.nilable(Integer)) }
      attr_reader :page_number

      sig { params(page_number: Integer).void }
      attr_writer :page_number

      # Page size default is 10 max is 100
      sig { returns(T.nilable(Integer)) }
      attr_reader :page_size

      sig { params(page_size: Integer).void }
      attr_writer :page_size

      # Filter by the payment interval, for example `Month` or `Year`. Each subscription
      # in the list has one of these intervals.
      sig do
        returns(
          T.nilable(
            T::Array[
              Dodopayments::SubscriptionListParams::PaymentFrequencyInterval::OrSymbol
            ]
          )
        )
      end
      attr_reader :payment_frequency_interval

      sig do
        params(
          payment_frequency_interval:
            T::Array[
              Dodopayments::SubscriptionListParams::PaymentFrequencyInterval::OrSymbol
            ]
        ).void
      end
      attr_writer :payment_frequency_interval

      # Filter by product id
      sig { returns(T.nilable(String)) }
      attr_reader :product_id

      sig { params(product_id: String).void }
      attr_writer :product_id

      # Find the subscriptions that contain this text in the subscription id, the
      # metadata, or the id, name or email of the customer. The text has 3 to 100
      # characters.
      sig { returns(T.nilable(String)) }
      attr_reader :q

      sig { params(q: String).void }
      attr_writer :q

      # Get the subscriptions with a `recurring_pre_tax_amount` that is equal to or more
      # than this value, in the smallest unit of the subscription currency.
      sig { returns(T.nilable(Integer)) }
      attr_reader :recurring_pre_tax_amount_gte

      sig { params(recurring_pre_tax_amount_gte: Integer).void }
      attr_writer :recurring_pre_tax_amount_gte

      # Get the subscriptions with a `recurring_pre_tax_amount` that is equal to or less
      # than this value, in the smallest unit of the subscription currency.
      sig { returns(T.nilable(Integer)) }
      attr_reader :recurring_pre_tax_amount_lte

      sig { params(recurring_pre_tax_amount_lte: Integer).void }
      attr_writer :recurring_pre_tax_amount_lte

      # The field that sets the order of the list. The default is `created_at`. `amount`
      # compares `recurring_pre_tax_amount`, and it needs a `currency` filter.
      # Subscriptions with the same value are in `created_at` order, then in
      # `subscription_id` order. These orders also follow `sort_order`.
      sig do
        returns(
          T.nilable(Dodopayments::SubscriptionListParams::SortBy::OrSymbol)
        )
      end
      attr_reader :sort_by

      sig do
        params(
          sort_by: Dodopayments::SubscriptionListParams::SortBy::OrSymbol
        ).void
      end
      attr_writer :sort_by

      # The direction of the sort. The default is `desc`.
      sig do
        returns(
          T.nilable(Dodopayments::SubscriptionListParams::SortOrder::OrSymbol)
        )
      end
      attr_reader :sort_order

      sig do
        params(
          sort_order: Dodopayments::SubscriptionListParams::SortOrder::OrSymbol
        ).void
      end
      attr_writer :sort_order

      # Filter by status
      sig do
        returns(
          T.nilable(Dodopayments::SubscriptionListParams::Status::OrSymbol)
        )
      end
      attr_reader :status

      sig do
        params(
          status: Dodopayments::SubscriptionListParams::Status::OrSymbol
        ).void
      end
      attr_writer :status

      # Filter by more than one status. Each subscription in the list has one of these
      # statuses. With `status`, each subscription must also have that status.
      sig do
        returns(T.nilable(T::Array[Dodopayments::SubscriptionStatus::OrSymbol]))
      end
      attr_reader :statuses

      sig do
        params(
          statuses: T::Array[Dodopayments::SubscriptionStatus::OrSymbol]
        ).void
      end
      attr_writer :statuses

      sig do
        params(
          billing_country:
            T::Array[
              Dodopayments::SubscriptionListParams::BillingCountry::OrSymbol
            ],
          brand_id: String,
          cancel_at_next_billing_date: T::Boolean,
          created_at_gte: Time,
          created_at_lte: Time,
          currency: Dodopayments::SubscriptionListParams::Currency::OrSymbol,
          customer_id: String,
          in_trial: T::Boolean,
          locale: String,
          next_billing_date_gte: Time,
          next_billing_date_lte: Time,
          page_number: Integer,
          page_size: Integer,
          payment_frequency_interval:
            T::Array[
              Dodopayments::SubscriptionListParams::PaymentFrequencyInterval::OrSymbol
            ],
          product_id: String,
          q: String,
          recurring_pre_tax_amount_gte: Integer,
          recurring_pre_tax_amount_lte: Integer,
          sort_by: Dodopayments::SubscriptionListParams::SortBy::OrSymbol,
          sort_order: Dodopayments::SubscriptionListParams::SortOrder::OrSymbol,
          status: Dodopayments::SubscriptionListParams::Status::OrSymbol,
          statuses: T::Array[Dodopayments::SubscriptionStatus::OrSymbol],
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # Filter by the billing country. Each subscription in the list has one of these
        # countries.
        billing_country: nil,
        # filter by Brand id
        brand_id: nil,
        # Filter by cancel_at_next_billing_date (subscriptions scheduled for cancellation)
        cancel_at_next_billing_date: nil,
        # Get events after this created time
        created_at_gte: nil,
        # Get events created before this time
        created_at_lte: nil,
        # Filter by currency
        currency: nil,
        # Filter by customer id
        customer_id: nil,
        # Filter by the trial. `true` gives the subscriptions with a trial that runs now:
        # `status` is `active` and `trial_end` is after the current time. `false` gives
        # all other subscriptions. For a business with a very large number of
        # subscriptions, `false` can use all of the time of a list query. Then add a
        # filter, for example `created_at_gte`.
        in_trial: nil,
        # Shows the translated name, description and unit of the catalog entities in this
        # locale. The value must be a code from `GET /locales`, for example `fr`. A field
        # with no translation, an unknown code, or no code shows the base text.
        #
        # Do not send a text from a localized response back in a create or update request.
        # The base text then changes to the translated text.
        locale: nil,
        # Get the subscriptions with a next billing date at or after this time
        next_billing_date_gte: nil,
        # Get the subscriptions with a next billing date at or before this time
        next_billing_date_lte: nil,
        # Page number default is 0
        page_number: nil,
        # Page size default is 10 max is 100
        page_size: nil,
        # Filter by the payment interval, for example `Month` or `Year`. Each subscription
        # in the list has one of these intervals.
        payment_frequency_interval: nil,
        # Filter by product id
        product_id: nil,
        # Find the subscriptions that contain this text in the subscription id, the
        # metadata, or the id, name or email of the customer. The text has 3 to 100
        # characters.
        q: nil,
        # Get the subscriptions with a `recurring_pre_tax_amount` that is equal to or more
        # than this value, in the smallest unit of the subscription currency.
        recurring_pre_tax_amount_gte: nil,
        # Get the subscriptions with a `recurring_pre_tax_amount` that is equal to or less
        # than this value, in the smallest unit of the subscription currency.
        recurring_pre_tax_amount_lte: nil,
        # The field that sets the order of the list. The default is `created_at`. `amount`
        # compares `recurring_pre_tax_amount`, and it needs a `currency` filter.
        # Subscriptions with the same value are in `created_at` order, then in
        # `subscription_id` order. These orders also follow `sort_order`.
        sort_by: nil,
        # The direction of the sort. The default is `desc`.
        sort_order: nil,
        # Filter by status
        status: nil,
        # Filter by more than one status. Each subscription in the list has one of these
        # statuses. With `status`, each subscription must also have that status.
        statuses: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            billing_country:
              T::Array[
                Dodopayments::SubscriptionListParams::BillingCountry::OrSymbol
              ],
            brand_id: String,
            cancel_at_next_billing_date: T::Boolean,
            created_at_gte: Time,
            created_at_lte: Time,
            currency: Dodopayments::SubscriptionListParams::Currency::OrSymbol,
            customer_id: String,
            in_trial: T::Boolean,
            locale: String,
            next_billing_date_gte: Time,
            next_billing_date_lte: Time,
            page_number: Integer,
            page_size: Integer,
            payment_frequency_interval:
              T::Array[
                Dodopayments::SubscriptionListParams::PaymentFrequencyInterval::OrSymbol
              ],
            product_id: String,
            q: String,
            recurring_pre_tax_amount_gte: Integer,
            recurring_pre_tax_amount_lte: Integer,
            sort_by: Dodopayments::SubscriptionListParams::SortBy::OrSymbol,
            sort_order:
              Dodopayments::SubscriptionListParams::SortOrder::OrSymbol,
            status: Dodopayments::SubscriptionListParams::Status::OrSymbol,
            statuses: T::Array[Dodopayments::SubscriptionStatus::OrSymbol],
            request_options: Dodopayments::RequestOptions
          }
        )
      end
      def to_hash
      end

      # ISO country code alpha2 variant
      module BillingCountry
        extend Dodopayments::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Dodopayments::SubscriptionListParams::BillingCountry)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        AF =
          T.let(
            :AF,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        AX =
          T.let(
            :AX,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        AL =
          T.let(
            :AL,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        DZ =
          T.let(
            :DZ,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        AS =
          T.let(
            :AS,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        AD =
          T.let(
            :AD,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        AO =
          T.let(
            :AO,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        AI =
          T.let(
            :AI,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        AQ =
          T.let(
            :AQ,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        AG =
          T.let(
            :AG,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        AR =
          T.let(
            :AR,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        AM =
          T.let(
            :AM,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        AW =
          T.let(
            :AW,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        AU =
          T.let(
            :AU,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        AT =
          T.let(
            :AT,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        AZ =
          T.let(
            :AZ,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        BS =
          T.let(
            :BS,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        BH =
          T.let(
            :BH,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        BD =
          T.let(
            :BD,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        BB =
          T.let(
            :BB,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        BY =
          T.let(
            :BY,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        BE =
          T.let(
            :BE,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        BZ =
          T.let(
            :BZ,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        BJ =
          T.let(
            :BJ,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        BM =
          T.let(
            :BM,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        BT =
          T.let(
            :BT,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        BO =
          T.let(
            :BO,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        BQ =
          T.let(
            :BQ,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        BA =
          T.let(
            :BA,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        BW =
          T.let(
            :BW,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        BV =
          T.let(
            :BV,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        BR =
          T.let(
            :BR,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        IO =
          T.let(
            :IO,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        BN =
          T.let(
            :BN,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        BG =
          T.let(
            :BG,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        BF =
          T.let(
            :BF,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        BI =
          T.let(
            :BI,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        KH =
          T.let(
            :KH,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        CM =
          T.let(
            :CM,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        CA =
          T.let(
            :CA,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        CV =
          T.let(
            :CV,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        KY =
          T.let(
            :KY,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        CF =
          T.let(
            :CF,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        TD =
          T.let(
            :TD,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        CL =
          T.let(
            :CL,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        CN =
          T.let(
            :CN,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        CX =
          T.let(
            :CX,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        CC =
          T.let(
            :CC,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        CO =
          T.let(
            :CO,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        KM =
          T.let(
            :KM,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        CG =
          T.let(
            :CG,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        CD =
          T.let(
            :CD,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        CK =
          T.let(
            :CK,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        CR =
          T.let(
            :CR,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        CI =
          T.let(
            :CI,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        HR =
          T.let(
            :HR,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        CU =
          T.let(
            :CU,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        CW =
          T.let(
            :CW,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        CY =
          T.let(
            :CY,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        CZ =
          T.let(
            :CZ,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        DK =
          T.let(
            :DK,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        DJ =
          T.let(
            :DJ,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        DM =
          T.let(
            :DM,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        DO =
          T.let(
            :DO,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        EC =
          T.let(
            :EC,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        EG =
          T.let(
            :EG,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        SV =
          T.let(
            :SV,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        GQ =
          T.let(
            :GQ,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        ER =
          T.let(
            :ER,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        EE =
          T.let(
            :EE,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        ET =
          T.let(
            :ET,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        FK =
          T.let(
            :FK,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        FO =
          T.let(
            :FO,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        FJ =
          T.let(
            :FJ,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        FI =
          T.let(
            :FI,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        FR =
          T.let(
            :FR,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        GF =
          T.let(
            :GF,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        PF =
          T.let(
            :PF,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        TF =
          T.let(
            :TF,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        GA =
          T.let(
            :GA,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        GM =
          T.let(
            :GM,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        GE =
          T.let(
            :GE,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        DE =
          T.let(
            :DE,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        GH =
          T.let(
            :GH,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        GI =
          T.let(
            :GI,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        GR =
          T.let(
            :GR,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        GL =
          T.let(
            :GL,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        GD =
          T.let(
            :GD,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        GP =
          T.let(
            :GP,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        GU =
          T.let(
            :GU,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        GT =
          T.let(
            :GT,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        GG =
          T.let(
            :GG,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        GN =
          T.let(
            :GN,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        GW =
          T.let(
            :GW,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        GY =
          T.let(
            :GY,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        HT =
          T.let(
            :HT,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        HM =
          T.let(
            :HM,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        VA =
          T.let(
            :VA,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        HN =
          T.let(
            :HN,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        HK =
          T.let(
            :HK,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        HU =
          T.let(
            :HU,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        IS =
          T.let(
            :IS,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        IN =
          T.let(
            :IN,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        ID =
          T.let(
            :ID,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        IR =
          T.let(
            :IR,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        IQ =
          T.let(
            :IQ,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        IE =
          T.let(
            :IE,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        IM =
          T.let(
            :IM,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        IL =
          T.let(
            :IL,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        IT =
          T.let(
            :IT,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        JM =
          T.let(
            :JM,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        JP =
          T.let(
            :JP,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        JE =
          T.let(
            :JE,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        JO =
          T.let(
            :JO,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        KZ =
          T.let(
            :KZ,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        KE =
          T.let(
            :KE,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        KI =
          T.let(
            :KI,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        KP =
          T.let(
            :KP,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        KR =
          T.let(
            :KR,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        KW =
          T.let(
            :KW,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        KG =
          T.let(
            :KG,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        LA =
          T.let(
            :LA,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        LV =
          T.let(
            :LV,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        LB =
          T.let(
            :LB,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        LS =
          T.let(
            :LS,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        LR =
          T.let(
            :LR,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        LY =
          T.let(
            :LY,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        LI =
          T.let(
            :LI,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        LT =
          T.let(
            :LT,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        LU =
          T.let(
            :LU,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        MO =
          T.let(
            :MO,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        MK =
          T.let(
            :MK,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        MG =
          T.let(
            :MG,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        MW =
          T.let(
            :MW,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        MY =
          T.let(
            :MY,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        MV =
          T.let(
            :MV,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        ML =
          T.let(
            :ML,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        MT =
          T.let(
            :MT,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        MH =
          T.let(
            :MH,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        MQ =
          T.let(
            :MQ,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        MR =
          T.let(
            :MR,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        MU =
          T.let(
            :MU,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        YT =
          T.let(
            :YT,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        MX =
          T.let(
            :MX,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        FM =
          T.let(
            :FM,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        MD =
          T.let(
            :MD,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        MC =
          T.let(
            :MC,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        MN =
          T.let(
            :MN,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        ME =
          T.let(
            :ME,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        MS =
          T.let(
            :MS,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        MA =
          T.let(
            :MA,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        MZ =
          T.let(
            :MZ,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        MM =
          T.let(
            :MM,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        NA =
          T.let(
            :NA,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        NR =
          T.let(
            :NR,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        NP =
          T.let(
            :NP,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        NL =
          T.let(
            :NL,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        NC =
          T.let(
            :NC,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        NZ =
          T.let(
            :NZ,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        NI =
          T.let(
            :NI,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        NE =
          T.let(
            :NE,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        NG =
          T.let(
            :NG,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        NU =
          T.let(
            :NU,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        NF =
          T.let(
            :NF,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        MP =
          T.let(
            :MP,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        NO =
          T.let(
            :NO,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        OM =
          T.let(
            :OM,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        PK =
          T.let(
            :PK,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        PW =
          T.let(
            :PW,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        PS =
          T.let(
            :PS,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        PA =
          T.let(
            :PA,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        PG =
          T.let(
            :PG,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        PY =
          T.let(
            :PY,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        PE =
          T.let(
            :PE,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        PH =
          T.let(
            :PH,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        PN =
          T.let(
            :PN,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        PL =
          T.let(
            :PL,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        PT =
          T.let(
            :PT,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        PR =
          T.let(
            :PR,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        QA =
          T.let(
            :QA,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        RE =
          T.let(
            :RE,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        RO =
          T.let(
            :RO,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        RU =
          T.let(
            :RU,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        RW =
          T.let(
            :RW,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        BL =
          T.let(
            :BL,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        SH =
          T.let(
            :SH,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        KN =
          T.let(
            :KN,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        LC =
          T.let(
            :LC,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        MF =
          T.let(
            :MF,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        PM =
          T.let(
            :PM,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        VC =
          T.let(
            :VC,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        WS =
          T.let(
            :WS,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        SM =
          T.let(
            :SM,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        ST =
          T.let(
            :ST,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        SA =
          T.let(
            :SA,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        SN =
          T.let(
            :SN,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        RS =
          T.let(
            :RS,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        SC =
          T.let(
            :SC,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        SL =
          T.let(
            :SL,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        SG =
          T.let(
            :SG,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        SX =
          T.let(
            :SX,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        SK =
          T.let(
            :SK,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        SI =
          T.let(
            :SI,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        SB =
          T.let(
            :SB,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        SO =
          T.let(
            :SO,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        ZA =
          T.let(
            :ZA,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        GS =
          T.let(
            :GS,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        SS =
          T.let(
            :SS,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        ES =
          T.let(
            :ES,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        LK =
          T.let(
            :LK,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        SD =
          T.let(
            :SD,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        SR =
          T.let(
            :SR,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        SJ =
          T.let(
            :SJ,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        SZ =
          T.let(
            :SZ,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        SE =
          T.let(
            :SE,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        CH =
          T.let(
            :CH,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        SY =
          T.let(
            :SY,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        TW =
          T.let(
            :TW,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        TJ =
          T.let(
            :TJ,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        TZ =
          T.let(
            :TZ,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        TH =
          T.let(
            :TH,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        TL =
          T.let(
            :TL,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        TG =
          T.let(
            :TG,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        TK =
          T.let(
            :TK,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        TO =
          T.let(
            :TO,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        TT =
          T.let(
            :TT,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        TN =
          T.let(
            :TN,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        TR =
          T.let(
            :TR,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        TM =
          T.let(
            :TM,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        TC =
          T.let(
            :TC,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        TV =
          T.let(
            :TV,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        UG =
          T.let(
            :UG,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        UA =
          T.let(
            :UA,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        AE =
          T.let(
            :AE,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        GB =
          T.let(
            :GB,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        UM =
          T.let(
            :UM,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        US =
          T.let(
            :US,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        UY =
          T.let(
            :UY,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        UZ =
          T.let(
            :UZ,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        VU =
          T.let(
            :VU,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        VE =
          T.let(
            :VE,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        VN =
          T.let(
            :VN,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        VG =
          T.let(
            :VG,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        VI =
          T.let(
            :VI,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        WF =
          T.let(
            :WF,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        EH =
          T.let(
            :EH,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        YE =
          T.let(
            :YE,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        ZM =
          T.let(
            :ZM,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )
        ZW =
          T.let(
            :ZW,
            Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Dodopayments::SubscriptionListParams::BillingCountry::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      # Filter by currency
      module Currency
        extend Dodopayments::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Dodopayments::SubscriptionListParams::Currency)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        AED =
          T.let(
            :AED,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        ALL =
          T.let(
            :ALL,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        AMD =
          T.let(
            :AMD,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        ANG =
          T.let(
            :ANG,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        AOA =
          T.let(
            :AOA,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        ARS =
          T.let(
            :ARS,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        AUD =
          T.let(
            :AUD,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        AWG =
          T.let(
            :AWG,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        AZN =
          T.let(
            :AZN,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        BAM =
          T.let(
            :BAM,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        BBD =
          T.let(
            :BBD,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        BDT =
          T.let(
            :BDT,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        BGN =
          T.let(
            :BGN,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        BHD =
          T.let(
            :BHD,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        BIF =
          T.let(
            :BIF,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        BMD =
          T.let(
            :BMD,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        BND =
          T.let(
            :BND,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        BOB =
          T.let(
            :BOB,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        BRL =
          T.let(
            :BRL,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        BSD =
          T.let(
            :BSD,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        BWP =
          T.let(
            :BWP,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        BYN =
          T.let(
            :BYN,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        BZD =
          T.let(
            :BZD,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        CAD =
          T.let(
            :CAD,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        CHF =
          T.let(
            :CHF,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        CLP =
          T.let(
            :CLP,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        CNY =
          T.let(
            :CNY,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        COP =
          T.let(
            :COP,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        CRC =
          T.let(
            :CRC,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        CUP =
          T.let(
            :CUP,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        CVE =
          T.let(
            :CVE,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        CZK =
          T.let(
            :CZK,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        DJF =
          T.let(
            :DJF,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        DKK =
          T.let(
            :DKK,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        DOP =
          T.let(
            :DOP,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        DZD =
          T.let(
            :DZD,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        EGP =
          T.let(
            :EGP,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        ETB =
          T.let(
            :ETB,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        EUR =
          T.let(
            :EUR,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        FJD =
          T.let(
            :FJD,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        FKP =
          T.let(
            :FKP,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        GBP =
          T.let(
            :GBP,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        GEL =
          T.let(
            :GEL,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        GHS =
          T.let(
            :GHS,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        GIP =
          T.let(
            :GIP,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        GMD =
          T.let(
            :GMD,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        GNF =
          T.let(
            :GNF,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        GTQ =
          T.let(
            :GTQ,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        GYD =
          T.let(
            :GYD,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        HKD =
          T.let(
            :HKD,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        HNL =
          T.let(
            :HNL,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        HRK =
          T.let(
            :HRK,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        HTG =
          T.let(
            :HTG,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        HUF =
          T.let(
            :HUF,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        IDR =
          T.let(
            :IDR,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        ILS =
          T.let(
            :ILS,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        INR =
          T.let(
            :INR,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        IQD =
          T.let(
            :IQD,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        JMD =
          T.let(
            :JMD,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        JOD =
          T.let(
            :JOD,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        JPY =
          T.let(
            :JPY,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        KES =
          T.let(
            :KES,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        KGS =
          T.let(
            :KGS,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        KHR =
          T.let(
            :KHR,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        KMF =
          T.let(
            :KMF,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        KRW =
          T.let(
            :KRW,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        KWD =
          T.let(
            :KWD,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        KYD =
          T.let(
            :KYD,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        KZT =
          T.let(
            :KZT,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        LAK =
          T.let(
            :LAK,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        LBP =
          T.let(
            :LBP,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        LKR =
          T.let(
            :LKR,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        LRD =
          T.let(
            :LRD,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        LSL =
          T.let(
            :LSL,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        LYD =
          T.let(
            :LYD,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        MAD =
          T.let(
            :MAD,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        MDL =
          T.let(
            :MDL,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        MGA =
          T.let(
            :MGA,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        MKD =
          T.let(
            :MKD,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        MMK =
          T.let(
            :MMK,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        MNT =
          T.let(
            :MNT,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        MOP =
          T.let(
            :MOP,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        MRU =
          T.let(
            :MRU,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        MUR =
          T.let(
            :MUR,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        MVR =
          T.let(
            :MVR,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        MWK =
          T.let(
            :MWK,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        MXN =
          T.let(
            :MXN,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        MYR =
          T.let(
            :MYR,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        MZN =
          T.let(
            :MZN,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        NAD =
          T.let(
            :NAD,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        NGN =
          T.let(
            :NGN,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        NIO =
          T.let(
            :NIO,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        NOK =
          T.let(
            :NOK,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        NPR =
          T.let(
            :NPR,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        NZD =
          T.let(
            :NZD,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        OMR =
          T.let(
            :OMR,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        PAB =
          T.let(
            :PAB,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        PEN =
          T.let(
            :PEN,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        PGK =
          T.let(
            :PGK,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        PHP =
          T.let(
            :PHP,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        PKR =
          T.let(
            :PKR,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        PLN =
          T.let(
            :PLN,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        PYG =
          T.let(
            :PYG,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        QAR =
          T.let(
            :QAR,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        RON =
          T.let(
            :RON,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        RSD =
          T.let(
            :RSD,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        RUB =
          T.let(
            :RUB,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        RWF =
          T.let(
            :RWF,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        SAR =
          T.let(
            :SAR,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        SBD =
          T.let(
            :SBD,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        SCR =
          T.let(
            :SCR,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        SEK =
          T.let(
            :SEK,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        SGD =
          T.let(
            :SGD,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        SHP =
          T.let(
            :SHP,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        SLE =
          T.let(
            :SLE,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        SLL =
          T.let(
            :SLL,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        SOS =
          T.let(
            :SOS,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        SRD =
          T.let(
            :SRD,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        SSP =
          T.let(
            :SSP,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        STN =
          T.let(
            :STN,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        SVC =
          T.let(
            :SVC,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        SZL =
          T.let(
            :SZL,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        THB =
          T.let(
            :THB,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        TND =
          T.let(
            :TND,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        TOP =
          T.let(
            :TOP,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        TRY =
          T.let(
            :TRY,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        TTD =
          T.let(
            :TTD,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        TWD =
          T.let(
            :TWD,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        TZS =
          T.let(
            :TZS,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        UAH =
          T.let(
            :UAH,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        UGX =
          T.let(
            :UGX,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        USD =
          T.let(
            :USD,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        UYU =
          T.let(
            :UYU,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        UZS =
          T.let(
            :UZS,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        VES =
          T.let(
            :VES,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        VND =
          T.let(
            :VND,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        VUV =
          T.let(
            :VUV,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        WST =
          T.let(
            :WST,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        XAF =
          T.let(
            :XAF,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        XCD =
          T.let(
            :XCD,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        XOF =
          T.let(
            :XOF,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        XPF =
          T.let(
            :XPF,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        YER =
          T.let(
            :YER,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        ZAR =
          T.let(
            :ZAR,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )
        ZMW =
          T.let(
            :ZMW,
            Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Dodopayments::SubscriptionListParams::Currency::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      # Unit of a duration count (e.g. license-key validity period).
      module PaymentFrequencyInterval
        extend Dodopayments::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(
              Symbol,
              Dodopayments::SubscriptionListParams::PaymentFrequencyInterval
            )
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        DAY =
          T.let(
            :Day,
            Dodopayments::SubscriptionListParams::PaymentFrequencyInterval::TaggedSymbol
          )
        WEEK =
          T.let(
            :Week,
            Dodopayments::SubscriptionListParams::PaymentFrequencyInterval::TaggedSymbol
          )
        MONTH =
          T.let(
            :Month,
            Dodopayments::SubscriptionListParams::PaymentFrequencyInterval::TaggedSymbol
          )
        YEAR =
          T.let(
            :Year,
            Dodopayments::SubscriptionListParams::PaymentFrequencyInterval::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Dodopayments::SubscriptionListParams::PaymentFrequencyInterval::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      # The field that sets the order of the list. The default is `created_at`. `amount`
      # compares `recurring_pre_tax_amount`, and it needs a `currency` filter.
      # Subscriptions with the same value are in `created_at` order, then in
      # `subscription_id` order. These orders also follow `sort_order`.
      module SortBy
        extend Dodopayments::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Dodopayments::SubscriptionListParams::SortBy)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        CREATED_AT =
          T.let(
            :created_at,
            Dodopayments::SubscriptionListParams::SortBy::TaggedSymbol
          )
        NEXT_BILLING_DATE =
          T.let(
            :next_billing_date,
            Dodopayments::SubscriptionListParams::SortBy::TaggedSymbol
          )
        AMOUNT =
          T.let(
            :amount,
            Dodopayments::SubscriptionListParams::SortBy::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[Dodopayments::SubscriptionListParams::SortBy::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      # The direction of the sort. The default is `desc`.
      module SortOrder
        extend Dodopayments::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Dodopayments::SubscriptionListParams::SortOrder)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        ASC =
          T.let(
            :asc,
            Dodopayments::SubscriptionListParams::SortOrder::TaggedSymbol
          )
        DESC =
          T.let(
            :desc,
            Dodopayments::SubscriptionListParams::SortOrder::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Dodopayments::SubscriptionListParams::SortOrder::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      # Filter by status
      module Status
        extend Dodopayments::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Dodopayments::SubscriptionListParams::Status)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        PENDING =
          T.let(
            :pending,
            Dodopayments::SubscriptionListParams::Status::TaggedSymbol
          )
        ACTIVE =
          T.let(
            :active,
            Dodopayments::SubscriptionListParams::Status::TaggedSymbol
          )
        ON_HOLD =
          T.let(
            :on_hold,
            Dodopayments::SubscriptionListParams::Status::TaggedSymbol
          )
        PAUSED =
          T.let(
            :paused,
            Dodopayments::SubscriptionListParams::Status::TaggedSymbol
          )
        CANCELLED =
          T.let(
            :cancelled,
            Dodopayments::SubscriptionListParams::Status::TaggedSymbol
          )
        FAILED =
          T.let(
            :failed,
            Dodopayments::SubscriptionListParams::Status::TaggedSymbol
          )
        EXPIRED =
          T.let(
            :expired,
            Dodopayments::SubscriptionListParams::Status::TaggedSymbol
          )
        PAST_DUE =
          T.let(
            :past_due,
            Dodopayments::SubscriptionListParams::Status::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[Dodopayments::SubscriptionListParams::Status::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end

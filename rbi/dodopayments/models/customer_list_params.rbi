# typed: strong

module Dodopayments
  module Models
    class CustomerListParams < Dodopayments::Internal::Type::BaseModel
      extend Dodopayments::Internal::Type::RequestParameters::Converter
      include Dodopayments::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::CustomerListParams,
            Dodopayments::Internal::AnyHash
          )
        end

      # Filter by billing country. Each customer in the list has a minimum of one
      # payment with one of these countries.
      sig do
        returns(
          T.nilable(
            T::Array[Dodopayments::CustomerListParams::BillingCountry::OrSymbol]
          )
        )
      end
      attr_reader :billing_country

      sig do
        params(
          billing_country:
            T::Array[Dodopayments::CustomerListParams::BillingCountry::OrSymbol]
        ).void
      end
      attr_writer :billing_country

      # Filter customers created on or after this timestamp
      sig { returns(T.nilable(Time)) }
      attr_reader :created_at_gte

      sig { params(created_at_gte: Time).void }
      attr_writer :created_at_gte

      # Filter customers created on or before this timestamp
      sig { returns(T.nilable(Time)) }
      attr_reader :created_at_lte

      sig { params(created_at_lte: Time).void }
      attr_writer :created_at_lte

      # Filter by customer email
      sig { returns(T.nilable(String)) }
      attr_reader :email

      sig { params(email: String).void }
      attr_writer :email

      # With `true`, the list has only the customers with a minimum of one subscription
      # that gives access: status `active` or `past_due`. With `false`, the list has
      # only the customers with no such subscription.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :has_active_subscription

      sig { params(has_active_subscription: T::Boolean).void }
      attr_writer :has_active_subscription

      # With `true`, the list has only the customers with a minimum of one succeeded
      # payment. With `false`, the list has only the customers with no succeeded
      # payment.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :has_succeeded_payment

      sig { params(has_succeeded_payment: T::Boolean).void }
      attr_writer :has_succeeded_payment

      # Filter by customer name (partial match, case-insensitive)
      sig { returns(T.nilable(String)) }
      attr_reader :name

      sig { params(name: String).void }
      attr_writer :name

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

      # Find the customers that contain this text in the customer id, the name or the
      # email. The text has 3 to 100 characters.
      sig { returns(T.nilable(String)) }
      attr_reader :q

      sig { params(q: String).void }
      attr_writer :q

      # The field that sets the order of the list. The default is `created_at`.
      # Customers with the same value are in `created_at` order, then in `customer_id`
      # order. These orders also follow `sort_order`.
      sig do
        returns(T.nilable(Dodopayments::CustomerListParams::SortBy::OrSymbol))
      end
      attr_reader :sort_by

      sig do
        params(sort_by: Dodopayments::CustomerListParams::SortBy::OrSymbol).void
      end
      attr_writer :sort_by

      # The direction of the sort. The default is `desc`.
      sig do
        returns(
          T.nilable(Dodopayments::CustomerListParams::SortOrder::OrSymbol)
        )
      end
      attr_reader :sort_order

      sig do
        params(
          sort_order: Dodopayments::CustomerListParams::SortOrder::OrSymbol
        ).void
      end
      attr_writer :sort_order

      sig do
        params(
          billing_country:
            T::Array[
              Dodopayments::CustomerListParams::BillingCountry::OrSymbol
            ],
          created_at_gte: Time,
          created_at_lte: Time,
          email: String,
          has_active_subscription: T::Boolean,
          has_succeeded_payment: T::Boolean,
          name: String,
          page_number: Integer,
          page_size: Integer,
          q: String,
          sort_by: Dodopayments::CustomerListParams::SortBy::OrSymbol,
          sort_order: Dodopayments::CustomerListParams::SortOrder::OrSymbol,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # Filter by billing country. Each customer in the list has a minimum of one
        # payment with one of these countries.
        billing_country: nil,
        # Filter customers created on or after this timestamp
        created_at_gte: nil,
        # Filter customers created on or before this timestamp
        created_at_lte: nil,
        # Filter by customer email
        email: nil,
        # With `true`, the list has only the customers with a minimum of one subscription
        # that gives access: status `active` or `past_due`. With `false`, the list has
        # only the customers with no such subscription.
        has_active_subscription: nil,
        # With `true`, the list has only the customers with a minimum of one succeeded
        # payment. With `false`, the list has only the customers with no succeeded
        # payment.
        has_succeeded_payment: nil,
        # Filter by customer name (partial match, case-insensitive)
        name: nil,
        # Page number default is 0
        page_number: nil,
        # Page size default is 10 max is 100
        page_size: nil,
        # Find the customers that contain this text in the customer id, the name or the
        # email. The text has 3 to 100 characters.
        q: nil,
        # The field that sets the order of the list. The default is `created_at`.
        # Customers with the same value are in `created_at` order, then in `customer_id`
        # order. These orders also follow `sort_order`.
        sort_by: nil,
        # The direction of the sort. The default is `desc`.
        sort_order: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            billing_country:
              T::Array[
                Dodopayments::CustomerListParams::BillingCountry::OrSymbol
              ],
            created_at_gte: Time,
            created_at_lte: Time,
            email: String,
            has_active_subscription: T::Boolean,
            has_succeeded_payment: T::Boolean,
            name: String,
            page_number: Integer,
            page_size: Integer,
            q: String,
            sort_by: Dodopayments::CustomerListParams::SortBy::OrSymbol,
            sort_order: Dodopayments::CustomerListParams::SortOrder::OrSymbol,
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
            T.all(Symbol, Dodopayments::CustomerListParams::BillingCountry)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        AF =
          T.let(
            :AF,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        AX =
          T.let(
            :AX,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        AL =
          T.let(
            :AL,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        DZ =
          T.let(
            :DZ,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        AS =
          T.let(
            :AS,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        AD =
          T.let(
            :AD,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        AO =
          T.let(
            :AO,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        AI =
          T.let(
            :AI,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        AQ =
          T.let(
            :AQ,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        AG =
          T.let(
            :AG,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        AR =
          T.let(
            :AR,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        AM =
          T.let(
            :AM,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        AW =
          T.let(
            :AW,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        AU =
          T.let(
            :AU,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        AT =
          T.let(
            :AT,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        AZ =
          T.let(
            :AZ,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        BS =
          T.let(
            :BS,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        BH =
          T.let(
            :BH,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        BD =
          T.let(
            :BD,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        BB =
          T.let(
            :BB,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        BY =
          T.let(
            :BY,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        BE =
          T.let(
            :BE,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        BZ =
          T.let(
            :BZ,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        BJ =
          T.let(
            :BJ,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        BM =
          T.let(
            :BM,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        BT =
          T.let(
            :BT,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        BO =
          T.let(
            :BO,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        BQ =
          T.let(
            :BQ,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        BA =
          T.let(
            :BA,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        BW =
          T.let(
            :BW,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        BV =
          T.let(
            :BV,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        BR =
          T.let(
            :BR,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        IO =
          T.let(
            :IO,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        BN =
          T.let(
            :BN,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        BG =
          T.let(
            :BG,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        BF =
          T.let(
            :BF,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        BI =
          T.let(
            :BI,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        KH =
          T.let(
            :KH,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        CM =
          T.let(
            :CM,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        CA =
          T.let(
            :CA,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        CV =
          T.let(
            :CV,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        KY =
          T.let(
            :KY,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        CF =
          T.let(
            :CF,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        TD =
          T.let(
            :TD,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        CL =
          T.let(
            :CL,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        CN =
          T.let(
            :CN,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        CX =
          T.let(
            :CX,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        CC =
          T.let(
            :CC,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        CO =
          T.let(
            :CO,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        KM =
          T.let(
            :KM,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        CG =
          T.let(
            :CG,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        CD =
          T.let(
            :CD,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        CK =
          T.let(
            :CK,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        CR =
          T.let(
            :CR,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        CI =
          T.let(
            :CI,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        HR =
          T.let(
            :HR,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        CU =
          T.let(
            :CU,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        CW =
          T.let(
            :CW,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        CY =
          T.let(
            :CY,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        CZ =
          T.let(
            :CZ,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        DK =
          T.let(
            :DK,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        DJ =
          T.let(
            :DJ,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        DM =
          T.let(
            :DM,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        DO =
          T.let(
            :DO,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        EC =
          T.let(
            :EC,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        EG =
          T.let(
            :EG,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        SV =
          T.let(
            :SV,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        GQ =
          T.let(
            :GQ,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        ER =
          T.let(
            :ER,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        EE =
          T.let(
            :EE,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        ET =
          T.let(
            :ET,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        FK =
          T.let(
            :FK,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        FO =
          T.let(
            :FO,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        FJ =
          T.let(
            :FJ,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        FI =
          T.let(
            :FI,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        FR =
          T.let(
            :FR,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        GF =
          T.let(
            :GF,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        PF =
          T.let(
            :PF,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        TF =
          T.let(
            :TF,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        GA =
          T.let(
            :GA,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        GM =
          T.let(
            :GM,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        GE =
          T.let(
            :GE,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        DE =
          T.let(
            :DE,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        GH =
          T.let(
            :GH,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        GI =
          T.let(
            :GI,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        GR =
          T.let(
            :GR,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        GL =
          T.let(
            :GL,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        GD =
          T.let(
            :GD,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        GP =
          T.let(
            :GP,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        GU =
          T.let(
            :GU,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        GT =
          T.let(
            :GT,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        GG =
          T.let(
            :GG,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        GN =
          T.let(
            :GN,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        GW =
          T.let(
            :GW,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        GY =
          T.let(
            :GY,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        HT =
          T.let(
            :HT,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        HM =
          T.let(
            :HM,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        VA =
          T.let(
            :VA,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        HN =
          T.let(
            :HN,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        HK =
          T.let(
            :HK,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        HU =
          T.let(
            :HU,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        IS =
          T.let(
            :IS,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        IN =
          T.let(
            :IN,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        ID =
          T.let(
            :ID,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        IR =
          T.let(
            :IR,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        IQ =
          T.let(
            :IQ,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        IE =
          T.let(
            :IE,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        IM =
          T.let(
            :IM,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        IL =
          T.let(
            :IL,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        IT =
          T.let(
            :IT,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        JM =
          T.let(
            :JM,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        JP =
          T.let(
            :JP,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        JE =
          T.let(
            :JE,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        JO =
          T.let(
            :JO,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        KZ =
          T.let(
            :KZ,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        KE =
          T.let(
            :KE,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        KI =
          T.let(
            :KI,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        KP =
          T.let(
            :KP,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        KR =
          T.let(
            :KR,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        KW =
          T.let(
            :KW,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        KG =
          T.let(
            :KG,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        LA =
          T.let(
            :LA,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        LV =
          T.let(
            :LV,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        LB =
          T.let(
            :LB,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        LS =
          T.let(
            :LS,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        LR =
          T.let(
            :LR,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        LY =
          T.let(
            :LY,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        LI =
          T.let(
            :LI,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        LT =
          T.let(
            :LT,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        LU =
          T.let(
            :LU,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        MO =
          T.let(
            :MO,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        MK =
          T.let(
            :MK,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        MG =
          T.let(
            :MG,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        MW =
          T.let(
            :MW,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        MY =
          T.let(
            :MY,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        MV =
          T.let(
            :MV,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        ML =
          T.let(
            :ML,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        MT =
          T.let(
            :MT,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        MH =
          T.let(
            :MH,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        MQ =
          T.let(
            :MQ,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        MR =
          T.let(
            :MR,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        MU =
          T.let(
            :MU,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        YT =
          T.let(
            :YT,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        MX =
          T.let(
            :MX,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        FM =
          T.let(
            :FM,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        MD =
          T.let(
            :MD,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        MC =
          T.let(
            :MC,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        MN =
          T.let(
            :MN,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        ME =
          T.let(
            :ME,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        MS =
          T.let(
            :MS,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        MA =
          T.let(
            :MA,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        MZ =
          T.let(
            :MZ,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        MM =
          T.let(
            :MM,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        NA =
          T.let(
            :NA,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        NR =
          T.let(
            :NR,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        NP =
          T.let(
            :NP,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        NL =
          T.let(
            :NL,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        NC =
          T.let(
            :NC,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        NZ =
          T.let(
            :NZ,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        NI =
          T.let(
            :NI,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        NE =
          T.let(
            :NE,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        NG =
          T.let(
            :NG,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        NU =
          T.let(
            :NU,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        NF =
          T.let(
            :NF,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        MP =
          T.let(
            :MP,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        NO =
          T.let(
            :NO,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        OM =
          T.let(
            :OM,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        PK =
          T.let(
            :PK,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        PW =
          T.let(
            :PW,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        PS =
          T.let(
            :PS,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        PA =
          T.let(
            :PA,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        PG =
          T.let(
            :PG,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        PY =
          T.let(
            :PY,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        PE =
          T.let(
            :PE,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        PH =
          T.let(
            :PH,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        PN =
          T.let(
            :PN,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        PL =
          T.let(
            :PL,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        PT =
          T.let(
            :PT,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        PR =
          T.let(
            :PR,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        QA =
          T.let(
            :QA,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        RE =
          T.let(
            :RE,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        RO =
          T.let(
            :RO,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        RU =
          T.let(
            :RU,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        RW =
          T.let(
            :RW,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        BL =
          T.let(
            :BL,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        SH =
          T.let(
            :SH,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        KN =
          T.let(
            :KN,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        LC =
          T.let(
            :LC,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        MF =
          T.let(
            :MF,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        PM =
          T.let(
            :PM,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        VC =
          T.let(
            :VC,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        WS =
          T.let(
            :WS,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        SM =
          T.let(
            :SM,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        ST =
          T.let(
            :ST,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        SA =
          T.let(
            :SA,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        SN =
          T.let(
            :SN,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        RS =
          T.let(
            :RS,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        SC =
          T.let(
            :SC,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        SL =
          T.let(
            :SL,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        SG =
          T.let(
            :SG,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        SX =
          T.let(
            :SX,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        SK =
          T.let(
            :SK,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        SI =
          T.let(
            :SI,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        SB =
          T.let(
            :SB,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        SO =
          T.let(
            :SO,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        ZA =
          T.let(
            :ZA,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        GS =
          T.let(
            :GS,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        SS =
          T.let(
            :SS,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        ES =
          T.let(
            :ES,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        LK =
          T.let(
            :LK,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        SD =
          T.let(
            :SD,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        SR =
          T.let(
            :SR,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        SJ =
          T.let(
            :SJ,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        SZ =
          T.let(
            :SZ,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        SE =
          T.let(
            :SE,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        CH =
          T.let(
            :CH,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        SY =
          T.let(
            :SY,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        TW =
          T.let(
            :TW,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        TJ =
          T.let(
            :TJ,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        TZ =
          T.let(
            :TZ,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        TH =
          T.let(
            :TH,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        TL =
          T.let(
            :TL,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        TG =
          T.let(
            :TG,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        TK =
          T.let(
            :TK,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        TO =
          T.let(
            :TO,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        TT =
          T.let(
            :TT,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        TN =
          T.let(
            :TN,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        TR =
          T.let(
            :TR,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        TM =
          T.let(
            :TM,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        TC =
          T.let(
            :TC,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        TV =
          T.let(
            :TV,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        UG =
          T.let(
            :UG,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        UA =
          T.let(
            :UA,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        AE =
          T.let(
            :AE,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        GB =
          T.let(
            :GB,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        UM =
          T.let(
            :UM,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        US =
          T.let(
            :US,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        UY =
          T.let(
            :UY,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        UZ =
          T.let(
            :UZ,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        VU =
          T.let(
            :VU,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        VE =
          T.let(
            :VE,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        VN =
          T.let(
            :VN,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        VG =
          T.let(
            :VG,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        VI =
          T.let(
            :VI,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        WF =
          T.let(
            :WF,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        EH =
          T.let(
            :EH,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        YE =
          T.let(
            :YE,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        ZM =
          T.let(
            :ZM,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )
        ZW =
          T.let(
            :ZW,
            Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Dodopayments::CustomerListParams::BillingCountry::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      # The field that sets the order of the list. The default is `created_at`.
      # Customers with the same value are in `created_at` order, then in `customer_id`
      # order. These orders also follow `sort_order`.
      module SortBy
        extend Dodopayments::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Dodopayments::CustomerListParams::SortBy)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        CREATED_AT =
          T.let(
            :created_at,
            Dodopayments::CustomerListParams::SortBy::TaggedSymbol
          )
        NAME =
          T.let(:name, Dodopayments::CustomerListParams::SortBy::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Dodopayments::CustomerListParams::SortBy::TaggedSymbol]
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
            T.all(Symbol, Dodopayments::CustomerListParams::SortOrder)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        ASC =
          T.let(:asc, Dodopayments::CustomerListParams::SortOrder::TaggedSymbol)
        DESC =
          T.let(
            :desc,
            Dodopayments::CustomerListParams::SortOrder::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[Dodopayments::CustomerListParams::SortOrder::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end

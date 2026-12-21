# typed: strong

module Dodopayments
  module Models
    class RefundListParams < Dodopayments::Internal::Type::BaseModel
      extend Dodopayments::Internal::Type::RequestParameters::Converter
      include Dodopayments::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(Dodopayments::RefundListParams, Dodopayments::Internal::AnyHash)
        end

      # Get the refunds with an `amount` that is equal to or more than this value, in
      # the smallest unit of the refund currency.
      sig { returns(T.nilable(Integer)) }
      attr_reader :amount_gte

      sig { params(amount_gte: Integer).void }
      attr_writer :amount_gte

      # Get the refunds with an `amount` that is equal to or less than this value, in
      # the smallest unit of the refund currency.
      sig { returns(T.nilable(Integer)) }
      attr_reader :amount_lte

      sig { params(amount_lte: Integer).void }
      attr_writer :amount_lte

      # Filter by the billing country of the refunded payment. Each refund in the list
      # is for a payment with one of these countries.
      sig do
        returns(
          T.nilable(
            T::Array[Dodopayments::RefundListParams::BillingCountry::OrSymbol]
          )
        )
      end
      attr_reader :billing_country

      sig do
        params(
          billing_country:
            T::Array[Dodopayments::RefundListParams::BillingCountry::OrSymbol]
        ).void
      end
      attr_writer :billing_country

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
        returns(T.nilable(Dodopayments::RefundListParams::Currency::OrSymbol))
      end
      attr_reader :currency

      sig do
        params(
          currency: Dodopayments::RefundListParams::Currency::OrSymbol
        ).void
      end
      attr_writer :currency

      # Filter by customer_id
      sig { returns(T.nilable(String)) }
      attr_reader :customer_id

      sig { params(customer_id: String).void }
      attr_writer :customer_id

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

      # Find the refunds that contain this text in the refund id, the payment id, or the
      # id, name or email of the customer. The customer match needs the `customers:read`
      # scope. The text has 3 to 100 characters.
      sig { returns(T.nilable(String)) }
      attr_reader :q

      sig { params(q: String).void }
      attr_writer :q

      # The field that sets the order of the list. The default is `created_at`. `amount`
      # needs a `currency` filter. Refunds with the same value are in `created_at`
      # order, then in `refund_id` order. These orders also follow `sort_order`.
      sig do
        returns(T.nilable(Dodopayments::RefundListParams::SortBy::OrSymbol))
      end
      attr_reader :sort_by

      sig do
        params(sort_by: Dodopayments::RefundListParams::SortBy::OrSymbol).void
      end
      attr_writer :sort_by

      # The direction of the sort. The default is `desc`.
      sig do
        returns(T.nilable(Dodopayments::RefundListParams::SortOrder::OrSymbol))
      end
      attr_reader :sort_order

      sig do
        params(
          sort_order: Dodopayments::RefundListParams::SortOrder::OrSymbol
        ).void
      end
      attr_writer :sort_order

      # Filter by status
      sig do
        returns(T.nilable(Dodopayments::RefundListParams::Status::OrSymbol))
      end
      attr_reader :status

      sig do
        params(status: Dodopayments::RefundListParams::Status::OrSymbol).void
      end
      attr_writer :status

      # Filter by more than one status. Each refund in the list has one of these
      # statuses. With `status`, each refund must also have that status.
      sig do
        returns(
          T.nilable(T::Array[Dodopayments::RefundListParams::Status::OrSymbol])
        )
      end
      attr_reader :statuses

      sig do
        params(
          statuses: T::Array[Dodopayments::RefundListParams::Status::OrSymbol]
        ).void
      end
      attr_writer :statuses

      # Filter by subscription id
      sig { returns(T.nilable(String)) }
      attr_reader :subscription_id

      sig { params(subscription_id: String).void }
      attr_writer :subscription_id

      sig do
        params(
          amount_gte: Integer,
          amount_lte: Integer,
          billing_country:
            T::Array[Dodopayments::RefundListParams::BillingCountry::OrSymbol],
          created_at_gte: Time,
          created_at_lte: Time,
          currency: Dodopayments::RefundListParams::Currency::OrSymbol,
          customer_id: String,
          page_number: Integer,
          page_size: Integer,
          q: String,
          sort_by: Dodopayments::RefundListParams::SortBy::OrSymbol,
          sort_order: Dodopayments::RefundListParams::SortOrder::OrSymbol,
          status: Dodopayments::RefundListParams::Status::OrSymbol,
          statuses: T::Array[Dodopayments::RefundListParams::Status::OrSymbol],
          subscription_id: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # Get the refunds with an `amount` that is equal to or more than this value, in
        # the smallest unit of the refund currency.
        amount_gte: nil,
        # Get the refunds with an `amount` that is equal to or less than this value, in
        # the smallest unit of the refund currency.
        amount_lte: nil,
        # Filter by the billing country of the refunded payment. Each refund in the list
        # is for a payment with one of these countries.
        billing_country: nil,
        # Get events after this created time
        created_at_gte: nil,
        # Get events created before this time
        created_at_lte: nil,
        # Filter by currency
        currency: nil,
        # Filter by customer_id
        customer_id: nil,
        # Page number default is 0
        page_number: nil,
        # Page size default is 10 max is 100
        page_size: nil,
        # Find the refunds that contain this text in the refund id, the payment id, or the
        # id, name or email of the customer. The customer match needs the `customers:read`
        # scope. The text has 3 to 100 characters.
        q: nil,
        # The field that sets the order of the list. The default is `created_at`. `amount`
        # needs a `currency` filter. Refunds with the same value are in `created_at`
        # order, then in `refund_id` order. These orders also follow `sort_order`.
        sort_by: nil,
        # The direction of the sort. The default is `desc`.
        sort_order: nil,
        # Filter by status
        status: nil,
        # Filter by more than one status. Each refund in the list has one of these
        # statuses. With `status`, each refund must also have that status.
        statuses: nil,
        # Filter by subscription id
        subscription_id: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            amount_gte: Integer,
            amount_lte: Integer,
            billing_country:
              T::Array[
                Dodopayments::RefundListParams::BillingCountry::OrSymbol
              ],
            created_at_gte: Time,
            created_at_lte: Time,
            currency: Dodopayments::RefundListParams::Currency::OrSymbol,
            customer_id: String,
            page_number: Integer,
            page_size: Integer,
            q: String,
            sort_by: Dodopayments::RefundListParams::SortBy::OrSymbol,
            sort_order: Dodopayments::RefundListParams::SortOrder::OrSymbol,
            status: Dodopayments::RefundListParams::Status::OrSymbol,
            statuses:
              T::Array[Dodopayments::RefundListParams::Status::OrSymbol],
            subscription_id: String,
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
            T.all(Symbol, Dodopayments::RefundListParams::BillingCountry)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        AF =
          T.let(
            :AF,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        AX =
          T.let(
            :AX,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        AL =
          T.let(
            :AL,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        DZ =
          T.let(
            :DZ,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        AS =
          T.let(
            :AS,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        AD =
          T.let(
            :AD,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        AO =
          T.let(
            :AO,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        AI =
          T.let(
            :AI,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        AQ =
          T.let(
            :AQ,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        AG =
          T.let(
            :AG,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        AR =
          T.let(
            :AR,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        AM =
          T.let(
            :AM,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        AW =
          T.let(
            :AW,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        AU =
          T.let(
            :AU,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        AT =
          T.let(
            :AT,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        AZ =
          T.let(
            :AZ,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        BS =
          T.let(
            :BS,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        BH =
          T.let(
            :BH,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        BD =
          T.let(
            :BD,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        BB =
          T.let(
            :BB,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        BY =
          T.let(
            :BY,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        BE =
          T.let(
            :BE,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        BZ =
          T.let(
            :BZ,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        BJ =
          T.let(
            :BJ,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        BM =
          T.let(
            :BM,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        BT =
          T.let(
            :BT,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        BO =
          T.let(
            :BO,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        BQ =
          T.let(
            :BQ,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        BA =
          T.let(
            :BA,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        BW =
          T.let(
            :BW,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        BV =
          T.let(
            :BV,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        BR =
          T.let(
            :BR,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        IO =
          T.let(
            :IO,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        BN =
          T.let(
            :BN,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        BG =
          T.let(
            :BG,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        BF =
          T.let(
            :BF,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        BI =
          T.let(
            :BI,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        KH =
          T.let(
            :KH,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        CM =
          T.let(
            :CM,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        CA =
          T.let(
            :CA,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        CV =
          T.let(
            :CV,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        KY =
          T.let(
            :KY,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        CF =
          T.let(
            :CF,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        TD =
          T.let(
            :TD,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        CL =
          T.let(
            :CL,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        CN =
          T.let(
            :CN,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        CX =
          T.let(
            :CX,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        CC =
          T.let(
            :CC,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        CO =
          T.let(
            :CO,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        KM =
          T.let(
            :KM,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        CG =
          T.let(
            :CG,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        CD =
          T.let(
            :CD,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        CK =
          T.let(
            :CK,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        CR =
          T.let(
            :CR,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        CI =
          T.let(
            :CI,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        HR =
          T.let(
            :HR,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        CU =
          T.let(
            :CU,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        CW =
          T.let(
            :CW,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        CY =
          T.let(
            :CY,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        CZ =
          T.let(
            :CZ,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        DK =
          T.let(
            :DK,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        DJ =
          T.let(
            :DJ,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        DM =
          T.let(
            :DM,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        DO =
          T.let(
            :DO,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        EC =
          T.let(
            :EC,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        EG =
          T.let(
            :EG,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        SV =
          T.let(
            :SV,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        GQ =
          T.let(
            :GQ,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        ER =
          T.let(
            :ER,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        EE =
          T.let(
            :EE,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        ET =
          T.let(
            :ET,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        FK =
          T.let(
            :FK,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        FO =
          T.let(
            :FO,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        FJ =
          T.let(
            :FJ,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        FI =
          T.let(
            :FI,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        FR =
          T.let(
            :FR,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        GF =
          T.let(
            :GF,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        PF =
          T.let(
            :PF,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        TF =
          T.let(
            :TF,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        GA =
          T.let(
            :GA,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        GM =
          T.let(
            :GM,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        GE =
          T.let(
            :GE,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        DE =
          T.let(
            :DE,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        GH =
          T.let(
            :GH,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        GI =
          T.let(
            :GI,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        GR =
          T.let(
            :GR,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        GL =
          T.let(
            :GL,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        GD =
          T.let(
            :GD,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        GP =
          T.let(
            :GP,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        GU =
          T.let(
            :GU,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        GT =
          T.let(
            :GT,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        GG =
          T.let(
            :GG,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        GN =
          T.let(
            :GN,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        GW =
          T.let(
            :GW,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        GY =
          T.let(
            :GY,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        HT =
          T.let(
            :HT,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        HM =
          T.let(
            :HM,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        VA =
          T.let(
            :VA,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        HN =
          T.let(
            :HN,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        HK =
          T.let(
            :HK,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        HU =
          T.let(
            :HU,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        IS =
          T.let(
            :IS,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        IN =
          T.let(
            :IN,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        ID =
          T.let(
            :ID,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        IR =
          T.let(
            :IR,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        IQ =
          T.let(
            :IQ,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        IE =
          T.let(
            :IE,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        IM =
          T.let(
            :IM,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        IL =
          T.let(
            :IL,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        IT =
          T.let(
            :IT,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        JM =
          T.let(
            :JM,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        JP =
          T.let(
            :JP,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        JE =
          T.let(
            :JE,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        JO =
          T.let(
            :JO,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        KZ =
          T.let(
            :KZ,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        KE =
          T.let(
            :KE,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        KI =
          T.let(
            :KI,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        KP =
          T.let(
            :KP,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        KR =
          T.let(
            :KR,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        KW =
          T.let(
            :KW,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        KG =
          T.let(
            :KG,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        LA =
          T.let(
            :LA,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        LV =
          T.let(
            :LV,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        LB =
          T.let(
            :LB,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        LS =
          T.let(
            :LS,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        LR =
          T.let(
            :LR,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        LY =
          T.let(
            :LY,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        LI =
          T.let(
            :LI,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        LT =
          T.let(
            :LT,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        LU =
          T.let(
            :LU,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        MO =
          T.let(
            :MO,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        MK =
          T.let(
            :MK,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        MG =
          T.let(
            :MG,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        MW =
          T.let(
            :MW,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        MY =
          T.let(
            :MY,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        MV =
          T.let(
            :MV,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        ML =
          T.let(
            :ML,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        MT =
          T.let(
            :MT,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        MH =
          T.let(
            :MH,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        MQ =
          T.let(
            :MQ,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        MR =
          T.let(
            :MR,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        MU =
          T.let(
            :MU,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        YT =
          T.let(
            :YT,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        MX =
          T.let(
            :MX,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        FM =
          T.let(
            :FM,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        MD =
          T.let(
            :MD,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        MC =
          T.let(
            :MC,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        MN =
          T.let(
            :MN,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        ME =
          T.let(
            :ME,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        MS =
          T.let(
            :MS,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        MA =
          T.let(
            :MA,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        MZ =
          T.let(
            :MZ,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        MM =
          T.let(
            :MM,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        NA =
          T.let(
            :NA,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        NR =
          T.let(
            :NR,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        NP =
          T.let(
            :NP,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        NL =
          T.let(
            :NL,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        NC =
          T.let(
            :NC,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        NZ =
          T.let(
            :NZ,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        NI =
          T.let(
            :NI,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        NE =
          T.let(
            :NE,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        NG =
          T.let(
            :NG,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        NU =
          T.let(
            :NU,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        NF =
          T.let(
            :NF,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        MP =
          T.let(
            :MP,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        NO =
          T.let(
            :NO,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        OM =
          T.let(
            :OM,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        PK =
          T.let(
            :PK,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        PW =
          T.let(
            :PW,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        PS =
          T.let(
            :PS,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        PA =
          T.let(
            :PA,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        PG =
          T.let(
            :PG,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        PY =
          T.let(
            :PY,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        PE =
          T.let(
            :PE,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        PH =
          T.let(
            :PH,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        PN =
          T.let(
            :PN,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        PL =
          T.let(
            :PL,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        PT =
          T.let(
            :PT,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        PR =
          T.let(
            :PR,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        QA =
          T.let(
            :QA,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        RE =
          T.let(
            :RE,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        RO =
          T.let(
            :RO,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        RU =
          T.let(
            :RU,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        RW =
          T.let(
            :RW,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        BL =
          T.let(
            :BL,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        SH =
          T.let(
            :SH,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        KN =
          T.let(
            :KN,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        LC =
          T.let(
            :LC,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        MF =
          T.let(
            :MF,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        PM =
          T.let(
            :PM,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        VC =
          T.let(
            :VC,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        WS =
          T.let(
            :WS,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        SM =
          T.let(
            :SM,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        ST =
          T.let(
            :ST,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        SA =
          T.let(
            :SA,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        SN =
          T.let(
            :SN,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        RS =
          T.let(
            :RS,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        SC =
          T.let(
            :SC,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        SL =
          T.let(
            :SL,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        SG =
          T.let(
            :SG,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        SX =
          T.let(
            :SX,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        SK =
          T.let(
            :SK,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        SI =
          T.let(
            :SI,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        SB =
          T.let(
            :SB,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        SO =
          T.let(
            :SO,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        ZA =
          T.let(
            :ZA,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        GS =
          T.let(
            :GS,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        SS =
          T.let(
            :SS,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        ES =
          T.let(
            :ES,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        LK =
          T.let(
            :LK,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        SD =
          T.let(
            :SD,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        SR =
          T.let(
            :SR,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        SJ =
          T.let(
            :SJ,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        SZ =
          T.let(
            :SZ,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        SE =
          T.let(
            :SE,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        CH =
          T.let(
            :CH,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        SY =
          T.let(
            :SY,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        TW =
          T.let(
            :TW,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        TJ =
          T.let(
            :TJ,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        TZ =
          T.let(
            :TZ,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        TH =
          T.let(
            :TH,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        TL =
          T.let(
            :TL,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        TG =
          T.let(
            :TG,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        TK =
          T.let(
            :TK,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        TO =
          T.let(
            :TO,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        TT =
          T.let(
            :TT,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        TN =
          T.let(
            :TN,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        TR =
          T.let(
            :TR,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        TM =
          T.let(
            :TM,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        TC =
          T.let(
            :TC,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        TV =
          T.let(
            :TV,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        UG =
          T.let(
            :UG,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        UA =
          T.let(
            :UA,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        AE =
          T.let(
            :AE,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        GB =
          T.let(
            :GB,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        UM =
          T.let(
            :UM,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        US =
          T.let(
            :US,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        UY =
          T.let(
            :UY,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        UZ =
          T.let(
            :UZ,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        VU =
          T.let(
            :VU,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        VE =
          T.let(
            :VE,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        VN =
          T.let(
            :VN,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        VG =
          T.let(
            :VG,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        VI =
          T.let(
            :VI,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        WF =
          T.let(
            :WF,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        EH =
          T.let(
            :EH,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        YE =
          T.let(
            :YE,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        ZM =
          T.let(
            :ZM,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )
        ZW =
          T.let(
            :ZW,
            Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Dodopayments::RefundListParams::BillingCountry::TaggedSymbol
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
            T.all(Symbol, Dodopayments::RefundListParams::Currency)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        AED =
          T.let(:AED, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        ALL =
          T.let(:ALL, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        AMD =
          T.let(:AMD, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        ANG =
          T.let(:ANG, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        AOA =
          T.let(:AOA, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        ARS =
          T.let(:ARS, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        AUD =
          T.let(:AUD, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        AWG =
          T.let(:AWG, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        AZN =
          T.let(:AZN, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        BAM =
          T.let(:BAM, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        BBD =
          T.let(:BBD, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        BDT =
          T.let(:BDT, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        BGN =
          T.let(:BGN, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        BHD =
          T.let(:BHD, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        BIF =
          T.let(:BIF, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        BMD =
          T.let(:BMD, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        BND =
          T.let(:BND, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        BOB =
          T.let(:BOB, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        BRL =
          T.let(:BRL, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        BSD =
          T.let(:BSD, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        BWP =
          T.let(:BWP, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        BYN =
          T.let(:BYN, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        BZD =
          T.let(:BZD, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        CAD =
          T.let(:CAD, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        CHF =
          T.let(:CHF, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        CLP =
          T.let(:CLP, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        CNY =
          T.let(:CNY, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        COP =
          T.let(:COP, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        CRC =
          T.let(:CRC, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        CUP =
          T.let(:CUP, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        CVE =
          T.let(:CVE, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        CZK =
          T.let(:CZK, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        DJF =
          T.let(:DJF, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        DKK =
          T.let(:DKK, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        DOP =
          T.let(:DOP, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        DZD =
          T.let(:DZD, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        EGP =
          T.let(:EGP, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        ETB =
          T.let(:ETB, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        EUR =
          T.let(:EUR, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        FJD =
          T.let(:FJD, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        FKP =
          T.let(:FKP, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        GBP =
          T.let(:GBP, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        GEL =
          T.let(:GEL, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        GHS =
          T.let(:GHS, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        GIP =
          T.let(:GIP, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        GMD =
          T.let(:GMD, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        GNF =
          T.let(:GNF, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        GTQ =
          T.let(:GTQ, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        GYD =
          T.let(:GYD, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        HKD =
          T.let(:HKD, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        HNL =
          T.let(:HNL, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        HRK =
          T.let(:HRK, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        HTG =
          T.let(:HTG, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        HUF =
          T.let(:HUF, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        IDR =
          T.let(:IDR, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        ILS =
          T.let(:ILS, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        INR =
          T.let(:INR, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        IQD =
          T.let(:IQD, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        JMD =
          T.let(:JMD, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        JOD =
          T.let(:JOD, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        JPY =
          T.let(:JPY, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        KES =
          T.let(:KES, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        KGS =
          T.let(:KGS, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        KHR =
          T.let(:KHR, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        KMF =
          T.let(:KMF, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        KRW =
          T.let(:KRW, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        KWD =
          T.let(:KWD, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        KYD =
          T.let(:KYD, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        KZT =
          T.let(:KZT, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        LAK =
          T.let(:LAK, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        LBP =
          T.let(:LBP, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        LKR =
          T.let(:LKR, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        LRD =
          T.let(:LRD, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        LSL =
          T.let(:LSL, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        LYD =
          T.let(:LYD, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        MAD =
          T.let(:MAD, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        MDL =
          T.let(:MDL, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        MGA =
          T.let(:MGA, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        MKD =
          T.let(:MKD, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        MMK =
          T.let(:MMK, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        MNT =
          T.let(:MNT, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        MOP =
          T.let(:MOP, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        MRU =
          T.let(:MRU, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        MUR =
          T.let(:MUR, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        MVR =
          T.let(:MVR, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        MWK =
          T.let(:MWK, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        MXN =
          T.let(:MXN, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        MYR =
          T.let(:MYR, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        MZN =
          T.let(:MZN, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        NAD =
          T.let(:NAD, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        NGN =
          T.let(:NGN, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        NIO =
          T.let(:NIO, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        NOK =
          T.let(:NOK, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        NPR =
          T.let(:NPR, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        NZD =
          T.let(:NZD, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        OMR =
          T.let(:OMR, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        PAB =
          T.let(:PAB, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        PEN =
          T.let(:PEN, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        PGK =
          T.let(:PGK, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        PHP =
          T.let(:PHP, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        PKR =
          T.let(:PKR, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        PLN =
          T.let(:PLN, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        PYG =
          T.let(:PYG, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        QAR =
          T.let(:QAR, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        RON =
          T.let(:RON, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        RSD =
          T.let(:RSD, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        RUB =
          T.let(:RUB, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        RWF =
          T.let(:RWF, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        SAR =
          T.let(:SAR, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        SBD =
          T.let(:SBD, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        SCR =
          T.let(:SCR, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        SEK =
          T.let(:SEK, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        SGD =
          T.let(:SGD, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        SHP =
          T.let(:SHP, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        SLE =
          T.let(:SLE, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        SLL =
          T.let(:SLL, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        SOS =
          T.let(:SOS, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        SRD =
          T.let(:SRD, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        SSP =
          T.let(:SSP, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        STN =
          T.let(:STN, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        SVC =
          T.let(:SVC, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        SZL =
          T.let(:SZL, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        THB =
          T.let(:THB, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        TND =
          T.let(:TND, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        TOP =
          T.let(:TOP, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        TRY =
          T.let(:TRY, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        TTD =
          T.let(:TTD, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        TWD =
          T.let(:TWD, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        TZS =
          T.let(:TZS, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        UAH =
          T.let(:UAH, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        UGX =
          T.let(:UGX, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        USD =
          T.let(:USD, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        UYU =
          T.let(:UYU, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        UZS =
          T.let(:UZS, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        VES =
          T.let(:VES, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        VND =
          T.let(:VND, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        VUV =
          T.let(:VUV, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        WST =
          T.let(:WST, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        XAF =
          T.let(:XAF, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        XCD =
          T.let(:XCD, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        XOF =
          T.let(:XOF, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        XPF =
          T.let(:XPF, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        YER =
          T.let(:YER, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        ZAR =
          T.let(:ZAR, Dodopayments::RefundListParams::Currency::TaggedSymbol)
        ZMW =
          T.let(:ZMW, Dodopayments::RefundListParams::Currency::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Dodopayments::RefundListParams::Currency::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      # The field that sets the order of the list. The default is `created_at`. `amount`
      # needs a `currency` filter. Refunds with the same value are in `created_at`
      # order, then in `refund_id` order. These orders also follow `sort_order`.
      module SortBy
        extend Dodopayments::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Dodopayments::RefundListParams::SortBy) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        CREATED_AT =
          T.let(
            :created_at,
            Dodopayments::RefundListParams::SortBy::TaggedSymbol
          )
        AMOUNT =
          T.let(:amount, Dodopayments::RefundListParams::SortBy::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Dodopayments::RefundListParams::SortBy::TaggedSymbol]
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
            T.all(Symbol, Dodopayments::RefundListParams::SortOrder)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        ASC =
          T.let(:asc, Dodopayments::RefundListParams::SortOrder::TaggedSymbol)
        DESC =
          T.let(:desc, Dodopayments::RefundListParams::SortOrder::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Dodopayments::RefundListParams::SortOrder::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      # Filter by status
      module Status
        extend Dodopayments::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Dodopayments::RefundListParams::Status) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        SUCCEEDED =
          T.let(
            :succeeded,
            Dodopayments::RefundListParams::Status::TaggedSymbol
          )
        FAILED =
          T.let(:failed, Dodopayments::RefundListParams::Status::TaggedSymbol)
        PENDING =
          T.let(:pending, Dodopayments::RefundListParams::Status::TaggedSymbol)
        REVIEW =
          T.let(:review, Dodopayments::RefundListParams::Status::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Dodopayments::RefundListParams::Status::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end

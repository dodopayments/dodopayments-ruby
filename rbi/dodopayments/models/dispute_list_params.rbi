# typed: strong

module Dodopayments
  module Models
    class DisputeListParams < Dodopayments::Internal::Type::BaseModel
      extend Dodopayments::Internal::Type::RequestParameters::Converter
      include Dodopayments::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::DisputeListParams,
            Dodopayments::Internal::AnyHash
          )
        end

      # Get the disputes with an `amount` that is equal to or more than this value, in
      # the smallest unit of the dispute currency.
      sig { returns(T.nilable(Integer)) }
      attr_reader :amount_gte

      sig { params(amount_gte: Integer).void }
      attr_writer :amount_gte

      # Get the disputes with an `amount` that is equal to or less than this value, in
      # the smallest unit of the dispute currency.
      sig { returns(T.nilable(Integer)) }
      attr_reader :amount_lte

      sig { params(amount_lte: Integer).void }
      attr_writer :amount_lte

      # Filter by the billing country of the disputed payment. Each dispute in the list
      # is for a payment with one of these countries.
      sig do
        returns(
          T.nilable(
            T::Array[Dodopayments::DisputeListParams::BillingCountry::OrSymbol]
          )
        )
      end
      attr_reader :billing_country

      sig do
        params(
          billing_country:
            T::Array[Dodopayments::DisputeListParams::BillingCountry::OrSymbol]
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

      # Filter by the currency of the disputed amount.
      sig do
        returns(T.nilable(Dodopayments::DisputeListParams::Currency::OrSymbol))
      end
      attr_reader :currency

      sig do
        params(
          currency: Dodopayments::DisputeListParams::Currency::OrSymbol
        ).void
      end
      attr_writer :currency

      # Filter by customer_id
      sig { returns(T.nilable(String)) }
      attr_reader :customer_id

      sig { params(customer_id: String).void }
      attr_writer :customer_id

      # Filter by dispute stage
      sig do
        returns(
          T.nilable(Dodopayments::DisputeListParams::DisputeStage::OrSymbol)
        )
      end
      attr_reader :dispute_stage

      sig do
        params(
          dispute_stage: Dodopayments::DisputeListParams::DisputeStage::OrSymbol
        ).void
      end
      attr_writer :dispute_stage

      # Filter by more than one stage. Each dispute in the list has one of these stages.
      # With `dispute_stage`, each dispute must also have that stage.
      sig { returns(T.nilable(T::Array[Dodopayments::DisputeStage::OrSymbol])) }
      attr_reader :dispute_stages

      sig do
        params(
          dispute_stages: T::Array[Dodopayments::DisputeStage::OrSymbol]
        ).void
      end
      attr_writer :dispute_stages

      # Filter by dispute status
      sig do
        returns(
          T.nilable(Dodopayments::DisputeListParams::DisputeStatus::OrSymbol)
        )
      end
      attr_reader :dispute_status

      sig do
        params(
          dispute_status:
            Dodopayments::DisputeListParams::DisputeStatus::OrSymbol
        ).void
      end
      attr_writer :dispute_status

      # Filter by more than one status. Each dispute in the list has one of these
      # statuses. With `dispute_status`, each dispute must also have that status.
      sig do
        returns(T.nilable(T::Array[Dodopayments::DisputeStatus::OrSymbol]))
      end
      attr_reader :dispute_statuses

      sig do
        params(
          dispute_statuses: T::Array[Dodopayments::DisputeStatus::OrSymbol]
        ).void
      end
      attr_writer :dispute_statuses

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

      # The column that sets the order. The default is `created_at`. With `respond_by`,
      # open disputes are first, then the deadline in the direction of `sort_order`. To
      # show the nearest deadline first, send `sort_order=asc`.
      sig do
        returns(T.nilable(Dodopayments::DisputeListParams::SortBy::OrSymbol))
      end
      attr_reader :sort_by

      sig do
        params(sort_by: Dodopayments::DisputeListParams::SortBy::OrSymbol).void
      end
      attr_writer :sort_by

      # The sort direction. The default is `desc`.
      sig do
        returns(T.nilable(Dodopayments::DisputeListParams::SortOrder::OrSymbol))
      end
      attr_reader :sort_order

      sig do
        params(
          sort_order: Dodopayments::DisputeListParams::SortOrder::OrSymbol
        ).void
      end
      attr_writer :sort_order

      sig do
        params(
          amount_gte: Integer,
          amount_lte: Integer,
          billing_country:
            T::Array[Dodopayments::DisputeListParams::BillingCountry::OrSymbol],
          created_at_gte: Time,
          created_at_lte: Time,
          currency: Dodopayments::DisputeListParams::Currency::OrSymbol,
          customer_id: String,
          dispute_stage:
            Dodopayments::DisputeListParams::DisputeStage::OrSymbol,
          dispute_stages: T::Array[Dodopayments::DisputeStage::OrSymbol],
          dispute_status:
            Dodopayments::DisputeListParams::DisputeStatus::OrSymbol,
          dispute_statuses: T::Array[Dodopayments::DisputeStatus::OrSymbol],
          page_number: Integer,
          page_size: Integer,
          sort_by: Dodopayments::DisputeListParams::SortBy::OrSymbol,
          sort_order: Dodopayments::DisputeListParams::SortOrder::OrSymbol,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # Get the disputes with an `amount` that is equal to or more than this value, in
        # the smallest unit of the dispute currency.
        amount_gte: nil,
        # Get the disputes with an `amount` that is equal to or less than this value, in
        # the smallest unit of the dispute currency.
        amount_lte: nil,
        # Filter by the billing country of the disputed payment. Each dispute in the list
        # is for a payment with one of these countries.
        billing_country: nil,
        # Get events after this created time
        created_at_gte: nil,
        # Get events created before this time
        created_at_lte: nil,
        # Filter by the currency of the disputed amount.
        currency: nil,
        # Filter by customer_id
        customer_id: nil,
        # Filter by dispute stage
        dispute_stage: nil,
        # Filter by more than one stage. Each dispute in the list has one of these stages.
        # With `dispute_stage`, each dispute must also have that stage.
        dispute_stages: nil,
        # Filter by dispute status
        dispute_status: nil,
        # Filter by more than one status. Each dispute in the list has one of these
        # statuses. With `dispute_status`, each dispute must also have that status.
        dispute_statuses: nil,
        # Page number default is 0
        page_number: nil,
        # Page size default is 10 max is 100
        page_size: nil,
        # The column that sets the order. The default is `created_at`. With `respond_by`,
        # open disputes are first, then the deadline in the direction of `sort_order`. To
        # show the nearest deadline first, send `sort_order=asc`.
        sort_by: nil,
        # The sort direction. The default is `desc`.
        sort_order: nil,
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
                Dodopayments::DisputeListParams::BillingCountry::OrSymbol
              ],
            created_at_gte: Time,
            created_at_lte: Time,
            currency: Dodopayments::DisputeListParams::Currency::OrSymbol,
            customer_id: String,
            dispute_stage:
              Dodopayments::DisputeListParams::DisputeStage::OrSymbol,
            dispute_stages: T::Array[Dodopayments::DisputeStage::OrSymbol],
            dispute_status:
              Dodopayments::DisputeListParams::DisputeStatus::OrSymbol,
            dispute_statuses: T::Array[Dodopayments::DisputeStatus::OrSymbol],
            page_number: Integer,
            page_size: Integer,
            sort_by: Dodopayments::DisputeListParams::SortBy::OrSymbol,
            sort_order: Dodopayments::DisputeListParams::SortOrder::OrSymbol,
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
            T.all(Symbol, Dodopayments::DisputeListParams::BillingCountry)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        AF =
          T.let(
            :AF,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        AX =
          T.let(
            :AX,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        AL =
          T.let(
            :AL,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        DZ =
          T.let(
            :DZ,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        AS =
          T.let(
            :AS,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        AD =
          T.let(
            :AD,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        AO =
          T.let(
            :AO,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        AI =
          T.let(
            :AI,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        AQ =
          T.let(
            :AQ,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        AG =
          T.let(
            :AG,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        AR =
          T.let(
            :AR,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        AM =
          T.let(
            :AM,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        AW =
          T.let(
            :AW,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        AU =
          T.let(
            :AU,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        AT =
          T.let(
            :AT,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        AZ =
          T.let(
            :AZ,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        BS =
          T.let(
            :BS,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        BH =
          T.let(
            :BH,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        BD =
          T.let(
            :BD,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        BB =
          T.let(
            :BB,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        BY =
          T.let(
            :BY,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        BE =
          T.let(
            :BE,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        BZ =
          T.let(
            :BZ,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        BJ =
          T.let(
            :BJ,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        BM =
          T.let(
            :BM,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        BT =
          T.let(
            :BT,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        BO =
          T.let(
            :BO,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        BQ =
          T.let(
            :BQ,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        BA =
          T.let(
            :BA,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        BW =
          T.let(
            :BW,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        BV =
          T.let(
            :BV,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        BR =
          T.let(
            :BR,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        IO =
          T.let(
            :IO,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        BN =
          T.let(
            :BN,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        BG =
          T.let(
            :BG,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        BF =
          T.let(
            :BF,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        BI =
          T.let(
            :BI,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        KH =
          T.let(
            :KH,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        CM =
          T.let(
            :CM,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        CA =
          T.let(
            :CA,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        CV =
          T.let(
            :CV,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        KY =
          T.let(
            :KY,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        CF =
          T.let(
            :CF,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        TD =
          T.let(
            :TD,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        CL =
          T.let(
            :CL,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        CN =
          T.let(
            :CN,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        CX =
          T.let(
            :CX,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        CC =
          T.let(
            :CC,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        CO =
          T.let(
            :CO,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        KM =
          T.let(
            :KM,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        CG =
          T.let(
            :CG,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        CD =
          T.let(
            :CD,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        CK =
          T.let(
            :CK,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        CR =
          T.let(
            :CR,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        CI =
          T.let(
            :CI,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        HR =
          T.let(
            :HR,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        CU =
          T.let(
            :CU,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        CW =
          T.let(
            :CW,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        CY =
          T.let(
            :CY,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        CZ =
          T.let(
            :CZ,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        DK =
          T.let(
            :DK,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        DJ =
          T.let(
            :DJ,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        DM =
          T.let(
            :DM,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        DO =
          T.let(
            :DO,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        EC =
          T.let(
            :EC,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        EG =
          T.let(
            :EG,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        SV =
          T.let(
            :SV,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        GQ =
          T.let(
            :GQ,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        ER =
          T.let(
            :ER,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        EE =
          T.let(
            :EE,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        ET =
          T.let(
            :ET,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        FK =
          T.let(
            :FK,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        FO =
          T.let(
            :FO,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        FJ =
          T.let(
            :FJ,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        FI =
          T.let(
            :FI,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        FR =
          T.let(
            :FR,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        GF =
          T.let(
            :GF,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        PF =
          T.let(
            :PF,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        TF =
          T.let(
            :TF,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        GA =
          T.let(
            :GA,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        GM =
          T.let(
            :GM,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        GE =
          T.let(
            :GE,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        DE =
          T.let(
            :DE,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        GH =
          T.let(
            :GH,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        GI =
          T.let(
            :GI,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        GR =
          T.let(
            :GR,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        GL =
          T.let(
            :GL,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        GD =
          T.let(
            :GD,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        GP =
          T.let(
            :GP,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        GU =
          T.let(
            :GU,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        GT =
          T.let(
            :GT,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        GG =
          T.let(
            :GG,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        GN =
          T.let(
            :GN,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        GW =
          T.let(
            :GW,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        GY =
          T.let(
            :GY,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        HT =
          T.let(
            :HT,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        HM =
          T.let(
            :HM,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        VA =
          T.let(
            :VA,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        HN =
          T.let(
            :HN,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        HK =
          T.let(
            :HK,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        HU =
          T.let(
            :HU,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        IS =
          T.let(
            :IS,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        IN =
          T.let(
            :IN,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        ID =
          T.let(
            :ID,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        IR =
          T.let(
            :IR,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        IQ =
          T.let(
            :IQ,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        IE =
          T.let(
            :IE,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        IM =
          T.let(
            :IM,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        IL =
          T.let(
            :IL,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        IT =
          T.let(
            :IT,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        JM =
          T.let(
            :JM,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        JP =
          T.let(
            :JP,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        JE =
          T.let(
            :JE,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        JO =
          T.let(
            :JO,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        KZ =
          T.let(
            :KZ,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        KE =
          T.let(
            :KE,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        KI =
          T.let(
            :KI,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        KP =
          T.let(
            :KP,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        KR =
          T.let(
            :KR,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        KW =
          T.let(
            :KW,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        KG =
          T.let(
            :KG,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        LA =
          T.let(
            :LA,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        LV =
          T.let(
            :LV,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        LB =
          T.let(
            :LB,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        LS =
          T.let(
            :LS,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        LR =
          T.let(
            :LR,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        LY =
          T.let(
            :LY,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        LI =
          T.let(
            :LI,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        LT =
          T.let(
            :LT,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        LU =
          T.let(
            :LU,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        MO =
          T.let(
            :MO,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        MK =
          T.let(
            :MK,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        MG =
          T.let(
            :MG,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        MW =
          T.let(
            :MW,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        MY =
          T.let(
            :MY,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        MV =
          T.let(
            :MV,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        ML =
          T.let(
            :ML,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        MT =
          T.let(
            :MT,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        MH =
          T.let(
            :MH,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        MQ =
          T.let(
            :MQ,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        MR =
          T.let(
            :MR,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        MU =
          T.let(
            :MU,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        YT =
          T.let(
            :YT,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        MX =
          T.let(
            :MX,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        FM =
          T.let(
            :FM,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        MD =
          T.let(
            :MD,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        MC =
          T.let(
            :MC,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        MN =
          T.let(
            :MN,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        ME =
          T.let(
            :ME,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        MS =
          T.let(
            :MS,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        MA =
          T.let(
            :MA,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        MZ =
          T.let(
            :MZ,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        MM =
          T.let(
            :MM,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        NA =
          T.let(
            :NA,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        NR =
          T.let(
            :NR,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        NP =
          T.let(
            :NP,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        NL =
          T.let(
            :NL,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        NC =
          T.let(
            :NC,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        NZ =
          T.let(
            :NZ,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        NI =
          T.let(
            :NI,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        NE =
          T.let(
            :NE,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        NG =
          T.let(
            :NG,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        NU =
          T.let(
            :NU,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        NF =
          T.let(
            :NF,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        MP =
          T.let(
            :MP,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        NO =
          T.let(
            :NO,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        OM =
          T.let(
            :OM,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        PK =
          T.let(
            :PK,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        PW =
          T.let(
            :PW,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        PS =
          T.let(
            :PS,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        PA =
          T.let(
            :PA,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        PG =
          T.let(
            :PG,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        PY =
          T.let(
            :PY,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        PE =
          T.let(
            :PE,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        PH =
          T.let(
            :PH,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        PN =
          T.let(
            :PN,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        PL =
          T.let(
            :PL,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        PT =
          T.let(
            :PT,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        PR =
          T.let(
            :PR,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        QA =
          T.let(
            :QA,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        RE =
          T.let(
            :RE,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        RO =
          T.let(
            :RO,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        RU =
          T.let(
            :RU,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        RW =
          T.let(
            :RW,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        BL =
          T.let(
            :BL,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        SH =
          T.let(
            :SH,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        KN =
          T.let(
            :KN,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        LC =
          T.let(
            :LC,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        MF =
          T.let(
            :MF,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        PM =
          T.let(
            :PM,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        VC =
          T.let(
            :VC,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        WS =
          T.let(
            :WS,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        SM =
          T.let(
            :SM,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        ST =
          T.let(
            :ST,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        SA =
          T.let(
            :SA,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        SN =
          T.let(
            :SN,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        RS =
          T.let(
            :RS,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        SC =
          T.let(
            :SC,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        SL =
          T.let(
            :SL,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        SG =
          T.let(
            :SG,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        SX =
          T.let(
            :SX,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        SK =
          T.let(
            :SK,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        SI =
          T.let(
            :SI,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        SB =
          T.let(
            :SB,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        SO =
          T.let(
            :SO,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        ZA =
          T.let(
            :ZA,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        GS =
          T.let(
            :GS,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        SS =
          T.let(
            :SS,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        ES =
          T.let(
            :ES,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        LK =
          T.let(
            :LK,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        SD =
          T.let(
            :SD,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        SR =
          T.let(
            :SR,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        SJ =
          T.let(
            :SJ,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        SZ =
          T.let(
            :SZ,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        SE =
          T.let(
            :SE,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        CH =
          T.let(
            :CH,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        SY =
          T.let(
            :SY,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        TW =
          T.let(
            :TW,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        TJ =
          T.let(
            :TJ,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        TZ =
          T.let(
            :TZ,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        TH =
          T.let(
            :TH,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        TL =
          T.let(
            :TL,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        TG =
          T.let(
            :TG,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        TK =
          T.let(
            :TK,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        TO =
          T.let(
            :TO,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        TT =
          T.let(
            :TT,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        TN =
          T.let(
            :TN,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        TR =
          T.let(
            :TR,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        TM =
          T.let(
            :TM,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        TC =
          T.let(
            :TC,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        TV =
          T.let(
            :TV,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        UG =
          T.let(
            :UG,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        UA =
          T.let(
            :UA,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        AE =
          T.let(
            :AE,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        GB =
          T.let(
            :GB,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        UM =
          T.let(
            :UM,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        US =
          T.let(
            :US,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        UY =
          T.let(
            :UY,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        UZ =
          T.let(
            :UZ,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        VU =
          T.let(
            :VU,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        VE =
          T.let(
            :VE,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        VN =
          T.let(
            :VN,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        VG =
          T.let(
            :VG,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        VI =
          T.let(
            :VI,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        WF =
          T.let(
            :WF,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        EH =
          T.let(
            :EH,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        YE =
          T.let(
            :YE,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        ZM =
          T.let(
            :ZM,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )
        ZW =
          T.let(
            :ZW,
            Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Dodopayments::DisputeListParams::BillingCountry::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      # Filter by the currency of the disputed amount.
      module Currency
        extend Dodopayments::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Dodopayments::DisputeListParams::Currency)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        AED =
          T.let(:AED, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        ALL =
          T.let(:ALL, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        AMD =
          T.let(:AMD, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        ANG =
          T.let(:ANG, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        AOA =
          T.let(:AOA, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        ARS =
          T.let(:ARS, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        AUD =
          T.let(:AUD, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        AWG =
          T.let(:AWG, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        AZN =
          T.let(:AZN, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        BAM =
          T.let(:BAM, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        BBD =
          T.let(:BBD, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        BDT =
          T.let(:BDT, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        BGN =
          T.let(:BGN, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        BHD =
          T.let(:BHD, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        BIF =
          T.let(:BIF, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        BMD =
          T.let(:BMD, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        BND =
          T.let(:BND, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        BOB =
          T.let(:BOB, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        BRL =
          T.let(:BRL, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        BSD =
          T.let(:BSD, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        BWP =
          T.let(:BWP, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        BYN =
          T.let(:BYN, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        BZD =
          T.let(:BZD, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        CAD =
          T.let(:CAD, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        CHF =
          T.let(:CHF, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        CLP =
          T.let(:CLP, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        CNY =
          T.let(:CNY, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        COP =
          T.let(:COP, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        CRC =
          T.let(:CRC, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        CUP =
          T.let(:CUP, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        CVE =
          T.let(:CVE, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        CZK =
          T.let(:CZK, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        DJF =
          T.let(:DJF, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        DKK =
          T.let(:DKK, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        DOP =
          T.let(:DOP, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        DZD =
          T.let(:DZD, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        EGP =
          T.let(:EGP, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        ETB =
          T.let(:ETB, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        EUR =
          T.let(:EUR, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        FJD =
          T.let(:FJD, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        FKP =
          T.let(:FKP, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        GBP =
          T.let(:GBP, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        GEL =
          T.let(:GEL, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        GHS =
          T.let(:GHS, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        GIP =
          T.let(:GIP, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        GMD =
          T.let(:GMD, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        GNF =
          T.let(:GNF, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        GTQ =
          T.let(:GTQ, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        GYD =
          T.let(:GYD, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        HKD =
          T.let(:HKD, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        HNL =
          T.let(:HNL, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        HRK =
          T.let(:HRK, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        HTG =
          T.let(:HTG, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        HUF =
          T.let(:HUF, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        IDR =
          T.let(:IDR, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        ILS =
          T.let(:ILS, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        INR =
          T.let(:INR, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        IQD =
          T.let(:IQD, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        JMD =
          T.let(:JMD, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        JOD =
          T.let(:JOD, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        JPY =
          T.let(:JPY, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        KES =
          T.let(:KES, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        KGS =
          T.let(:KGS, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        KHR =
          T.let(:KHR, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        KMF =
          T.let(:KMF, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        KRW =
          T.let(:KRW, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        KWD =
          T.let(:KWD, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        KYD =
          T.let(:KYD, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        KZT =
          T.let(:KZT, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        LAK =
          T.let(:LAK, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        LBP =
          T.let(:LBP, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        LKR =
          T.let(:LKR, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        LRD =
          T.let(:LRD, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        LSL =
          T.let(:LSL, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        LYD =
          T.let(:LYD, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        MAD =
          T.let(:MAD, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        MDL =
          T.let(:MDL, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        MGA =
          T.let(:MGA, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        MKD =
          T.let(:MKD, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        MMK =
          T.let(:MMK, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        MNT =
          T.let(:MNT, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        MOP =
          T.let(:MOP, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        MRU =
          T.let(:MRU, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        MUR =
          T.let(:MUR, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        MVR =
          T.let(:MVR, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        MWK =
          T.let(:MWK, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        MXN =
          T.let(:MXN, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        MYR =
          T.let(:MYR, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        MZN =
          T.let(:MZN, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        NAD =
          T.let(:NAD, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        NGN =
          T.let(:NGN, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        NIO =
          T.let(:NIO, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        NOK =
          T.let(:NOK, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        NPR =
          T.let(:NPR, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        NZD =
          T.let(:NZD, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        OMR =
          T.let(:OMR, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        PAB =
          T.let(:PAB, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        PEN =
          T.let(:PEN, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        PGK =
          T.let(:PGK, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        PHP =
          T.let(:PHP, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        PKR =
          T.let(:PKR, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        PLN =
          T.let(:PLN, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        PYG =
          T.let(:PYG, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        QAR =
          T.let(:QAR, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        RON =
          T.let(:RON, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        RSD =
          T.let(:RSD, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        RUB =
          T.let(:RUB, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        RWF =
          T.let(:RWF, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        SAR =
          T.let(:SAR, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        SBD =
          T.let(:SBD, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        SCR =
          T.let(:SCR, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        SEK =
          T.let(:SEK, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        SGD =
          T.let(:SGD, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        SHP =
          T.let(:SHP, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        SLE =
          T.let(:SLE, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        SLL =
          T.let(:SLL, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        SOS =
          T.let(:SOS, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        SRD =
          T.let(:SRD, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        SSP =
          T.let(:SSP, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        STN =
          T.let(:STN, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        SVC =
          T.let(:SVC, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        SZL =
          T.let(:SZL, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        THB =
          T.let(:THB, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        TND =
          T.let(:TND, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        TOP =
          T.let(:TOP, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        TRY =
          T.let(:TRY, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        TTD =
          T.let(:TTD, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        TWD =
          T.let(:TWD, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        TZS =
          T.let(:TZS, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        UAH =
          T.let(:UAH, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        UGX =
          T.let(:UGX, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        USD =
          T.let(:USD, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        UYU =
          T.let(:UYU, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        UZS =
          T.let(:UZS, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        VES =
          T.let(:VES, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        VND =
          T.let(:VND, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        VUV =
          T.let(:VUV, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        WST =
          T.let(:WST, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        XAF =
          T.let(:XAF, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        XCD =
          T.let(:XCD, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        XOF =
          T.let(:XOF, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        XPF =
          T.let(:XPF, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        YER =
          T.let(:YER, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        ZAR =
          T.let(:ZAR, Dodopayments::DisputeListParams::Currency::TaggedSymbol)
        ZMW =
          T.let(:ZMW, Dodopayments::DisputeListParams::Currency::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Dodopayments::DisputeListParams::Currency::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      # Filter by dispute stage
      module DisputeStage
        extend Dodopayments::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Dodopayments::DisputeListParams::DisputeStage)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        PRE_DISPUTE =
          T.let(
            :pre_dispute,
            Dodopayments::DisputeListParams::DisputeStage::TaggedSymbol
          )
        DISPUTE =
          T.let(
            :dispute,
            Dodopayments::DisputeListParams::DisputeStage::TaggedSymbol
          )
        PRE_ARBITRATION =
          T.let(
            :pre_arbitration,
            Dodopayments::DisputeListParams::DisputeStage::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Dodopayments::DisputeListParams::DisputeStage::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      # Filter by dispute status
      module DisputeStatus
        extend Dodopayments::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Dodopayments::DisputeListParams::DisputeStatus)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        DISPUTE_OPENED =
          T.let(
            :dispute_opened,
            Dodopayments::DisputeListParams::DisputeStatus::TaggedSymbol
          )
        DISPUTE_EXPIRED =
          T.let(
            :dispute_expired,
            Dodopayments::DisputeListParams::DisputeStatus::TaggedSymbol
          )
        DISPUTE_ACCEPTED =
          T.let(
            :dispute_accepted,
            Dodopayments::DisputeListParams::DisputeStatus::TaggedSymbol
          )
        DISPUTE_CANCELLED =
          T.let(
            :dispute_cancelled,
            Dodopayments::DisputeListParams::DisputeStatus::TaggedSymbol
          )
        DISPUTE_CHALLENGED =
          T.let(
            :dispute_challenged,
            Dodopayments::DisputeListParams::DisputeStatus::TaggedSymbol
          )
        DISPUTE_WON =
          T.let(
            :dispute_won,
            Dodopayments::DisputeListParams::DisputeStatus::TaggedSymbol
          )
        DISPUTE_LOST =
          T.let(
            :dispute_lost,
            Dodopayments::DisputeListParams::DisputeStatus::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Dodopayments::DisputeListParams::DisputeStatus::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      # The column that sets the order. The default is `created_at`. With `respond_by`,
      # open disputes are first, then the deadline in the direction of `sort_order`. To
      # show the nearest deadline first, send `sort_order=asc`.
      module SortBy
        extend Dodopayments::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Dodopayments::DisputeListParams::SortBy)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        CREATED_AT =
          T.let(
            :created_at,
            Dodopayments::DisputeListParams::SortBy::TaggedSymbol
          )
        RESPOND_BY =
          T.let(
            :respond_by,
            Dodopayments::DisputeListParams::SortBy::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[Dodopayments::DisputeListParams::SortBy::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      # The sort direction. The default is `desc`.
      module SortOrder
        extend Dodopayments::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Dodopayments::DisputeListParams::SortOrder)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        ASC =
          T.let(:asc, Dodopayments::DisputeListParams::SortOrder::TaggedSymbol)
        DESC =
          T.let(:desc, Dodopayments::DisputeListParams::SortOrder::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Dodopayments::DisputeListParams::SortOrder::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end

# typed: strong

module Dodopayments
  module Models
    class PaymentListParams < Dodopayments::Internal::Type::BaseModel
      extend Dodopayments::Internal::Type::RequestParameters::Converter
      include Dodopayments::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            Dodopayments::PaymentListParams,
            Dodopayments::Internal::AnyHash
          )
        end

      # Filter by the billing country. Each payment in the list has one of these
      # countries.
      sig do
        returns(
          T.nilable(
            T::Array[Dodopayments::PaymentListParams::BillingCountry::OrSymbol]
          )
        )
      end
      attr_reader :billing_country

      sig do
        params(
          billing_country:
            T::Array[Dodopayments::PaymentListParams::BillingCountry::OrSymbol]
        ).void
      end
      attr_writer :billing_country

      # filter by Brand id
      sig { returns(T.nilable(String)) }
      attr_reader :brand_id

      sig { params(brand_id: String).void }
      attr_writer :brand_id

      # Filter by the card network, for example `Visa` or `Mastercard`. The filter
      # ignores the case of letters. Each payment in the list has one of these networks.
      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :card_network

      sig { params(card_network: T::Array[String]).void }
      attr_writer :card_network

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
        returns(T.nilable(Dodopayments::PaymentListParams::Currency::OrSymbol))
      end
      attr_reader :currency

      sig do
        params(
          currency: Dodopayments::PaymentListParams::Currency::OrSymbol
        ).void
      end
      attr_writer :currency

      # Filter by customer id
      sig { returns(T.nilable(String)) }
      attr_reader :customer_id

      sig { params(customer_id: String).void }
      attr_writer :customer_id

      # With `true`, the list has only the payments with a minimum of one dispute. With
      # `false`, the list has only the payments with no dispute.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :has_dispute

      sig { params(has_dispute: T::Boolean).void }
      attr_writer :has_dispute

      # With `true`, the list has only the payments with a minimum of one succeeded
      # refund. With `false`, the list has only the payments with no succeeded refund.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :has_refund

      sig { params(has_refund: T::Boolean).void }
      attr_writer :has_refund

      # Page number default is 0. Capped to bound OFFSET-based deep pagination, which
      # forces Postgres to scan and discard every preceding row.
      sig { returns(T.nilable(Integer)) }
      attr_reader :page_number

      sig { params(page_number: Integer).void }
      attr_writer :page_number

      # Page size default is 10 max is 100
      sig { returns(T.nilable(Integer)) }
      attr_reader :page_size

      sig { params(page_size: Integer).void }
      attr_writer :page_size

      # Filter by the payment method type, for example `credit`, `apple_pay` or
      # `upi_collect`. Each payment in the list has one of these types.
      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :payment_method_type

      sig { params(payment_method_type: T::Array[String]).void }
      attr_writer :payment_method_type

      # Filter by product id
      sig { returns(T.nilable(String)) }
      attr_reader :product_id

      sig { params(product_id: String).void }
      attr_writer :product_id

      # Find the payments that contain this text in the payment id, the metadata, or the
      # id, name or email of the customer. The text has 3 to 100 characters.
      sig { returns(T.nilable(String)) }
      attr_reader :q

      sig { params(q: String).void }
      attr_writer :q

      # The field that sets the order of the list. The default is `created_at`. With no
      # `currency` filter, `amount` compares the stored USD equivalent of each payment,
      # at the exchange rate on the payment date. Thus two payments in one currency can
      # be in a different order than their `total_amount`, because the rates on their
      # dates are different. For some adaptive pricing payments, the stored value does
      # not include the adaptive pricing fee. With a `currency` filter, `amount`
      # compares `total_amount`. Payments with the same value are in `created_at` order,
      # then in `payment_id` order. These orders also follow `sort_order`.
      sig do
        returns(T.nilable(Dodopayments::PaymentListParams::SortBy::OrSymbol))
      end
      attr_reader :sort_by

      sig do
        params(sort_by: Dodopayments::PaymentListParams::SortBy::OrSymbol).void
      end
      attr_writer :sort_by

      # The direction of the sort. The default is `desc`.
      sig do
        returns(T.nilable(Dodopayments::PaymentListParams::SortOrder::OrSymbol))
      end
      attr_reader :sort_order

      sig do
        params(
          sort_order: Dodopayments::PaymentListParams::SortOrder::OrSymbol
        ).void
      end
      attr_writer :sort_order

      # Filter by status
      sig do
        returns(T.nilable(Dodopayments::PaymentListParams::Status::OrSymbol))
      end
      attr_reader :status

      sig do
        params(status: Dodopayments::PaymentListParams::Status::OrSymbol).void
      end
      attr_writer :status

      # Filter by more than one status. Each payment in the list has one of these
      # statuses. With `status`, each payment must also have that status.
      sig { returns(T.nilable(T::Array[Dodopayments::IntentStatus::OrSymbol])) }
      attr_reader :statuses

      sig do
        params(statuses: T::Array[Dodopayments::IntentStatus::OrSymbol]).void
      end
      attr_writer :statuses

      # Filter by subscription id
      sig { returns(T.nilable(String)) }
      attr_reader :subscription_id

      sig { params(subscription_id: String).void }
      attr_writer :subscription_id

      # Get the payments with a `total_amount` that is equal to or more than this value,
      # in the smallest unit of the payment currency.
      sig { returns(T.nilable(Integer)) }
      attr_reader :total_amount_gte

      sig { params(total_amount_gte: Integer).void }
      attr_writer :total_amount_gte

      # Get the payments with a `total_amount` that is equal to or less than this value,
      # in the smallest unit of the payment currency.
      sig { returns(T.nilable(Integer)) }
      attr_reader :total_amount_lte

      sig { params(total_amount_lte: Integer).void }
      attr_writer :total_amount_lte

      # With `true`, the list has only the payments of accepted upsell offers. With
      # `false`, the list has only the other payments.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :upsell

      sig { params(upsell: T::Boolean).void }
      attr_writer :upsell

      # Filter by the upsell journey. The list has each payment of its offers, also a
      # failed one. It does not have the first payment of the journey.
      sig { returns(T.nilable(String)) }
      attr_reader :upsell_journey_id

      sig { params(upsell_journey_id: String).void }
      attr_writer :upsell_journey_id

      sig do
        params(
          billing_country:
            T::Array[Dodopayments::PaymentListParams::BillingCountry::OrSymbol],
          brand_id: String,
          card_network: T::Array[String],
          created_at_gte: Time,
          created_at_lte: Time,
          currency: Dodopayments::PaymentListParams::Currency::OrSymbol,
          customer_id: String,
          has_dispute: T::Boolean,
          has_refund: T::Boolean,
          page_number: Integer,
          page_size: Integer,
          payment_method_type: T::Array[String],
          product_id: String,
          q: String,
          sort_by: Dodopayments::PaymentListParams::SortBy::OrSymbol,
          sort_order: Dodopayments::PaymentListParams::SortOrder::OrSymbol,
          status: Dodopayments::PaymentListParams::Status::OrSymbol,
          statuses: T::Array[Dodopayments::IntentStatus::OrSymbol],
          subscription_id: String,
          total_amount_gte: Integer,
          total_amount_lte: Integer,
          upsell: T::Boolean,
          upsell_journey_id: String,
          request_options: Dodopayments::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # Filter by the billing country. Each payment in the list has one of these
        # countries.
        billing_country: nil,
        # filter by Brand id
        brand_id: nil,
        # Filter by the card network, for example `Visa` or `Mastercard`. The filter
        # ignores the case of letters. Each payment in the list has one of these networks.
        card_network: nil,
        # Get events after this created time
        created_at_gte: nil,
        # Get events created before this time
        created_at_lte: nil,
        # Filter by currency
        currency: nil,
        # Filter by customer id
        customer_id: nil,
        # With `true`, the list has only the payments with a minimum of one dispute. With
        # `false`, the list has only the payments with no dispute.
        has_dispute: nil,
        # With `true`, the list has only the payments with a minimum of one succeeded
        # refund. With `false`, the list has only the payments with no succeeded refund.
        has_refund: nil,
        # Page number default is 0. Capped to bound OFFSET-based deep pagination, which
        # forces Postgres to scan and discard every preceding row.
        page_number: nil,
        # Page size default is 10 max is 100
        page_size: nil,
        # Filter by the payment method type, for example `credit`, `apple_pay` or
        # `upi_collect`. Each payment in the list has one of these types.
        payment_method_type: nil,
        # Filter by product id
        product_id: nil,
        # Find the payments that contain this text in the payment id, the metadata, or the
        # id, name or email of the customer. The text has 3 to 100 characters.
        q: nil,
        # The field that sets the order of the list. The default is `created_at`. With no
        # `currency` filter, `amount` compares the stored USD equivalent of each payment,
        # at the exchange rate on the payment date. Thus two payments in one currency can
        # be in a different order than their `total_amount`, because the rates on their
        # dates are different. For some adaptive pricing payments, the stored value does
        # not include the adaptive pricing fee. With a `currency` filter, `amount`
        # compares `total_amount`. Payments with the same value are in `created_at` order,
        # then in `payment_id` order. These orders also follow `sort_order`.
        sort_by: nil,
        # The direction of the sort. The default is `desc`.
        sort_order: nil,
        # Filter by status
        status: nil,
        # Filter by more than one status. Each payment in the list has one of these
        # statuses. With `status`, each payment must also have that status.
        statuses: nil,
        # Filter by subscription id
        subscription_id: nil,
        # Get the payments with a `total_amount` that is equal to or more than this value,
        # in the smallest unit of the payment currency.
        total_amount_gte: nil,
        # Get the payments with a `total_amount` that is equal to or less than this value,
        # in the smallest unit of the payment currency.
        total_amount_lte: nil,
        # With `true`, the list has only the payments of accepted upsell offers. With
        # `false`, the list has only the other payments.
        upsell: nil,
        # Filter by the upsell journey. The list has each payment of its offers, also a
        # failed one. It does not have the first payment of the journey.
        upsell_journey_id: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            billing_country:
              T::Array[
                Dodopayments::PaymentListParams::BillingCountry::OrSymbol
              ],
            brand_id: String,
            card_network: T::Array[String],
            created_at_gte: Time,
            created_at_lte: Time,
            currency: Dodopayments::PaymentListParams::Currency::OrSymbol,
            customer_id: String,
            has_dispute: T::Boolean,
            has_refund: T::Boolean,
            page_number: Integer,
            page_size: Integer,
            payment_method_type: T::Array[String],
            product_id: String,
            q: String,
            sort_by: Dodopayments::PaymentListParams::SortBy::OrSymbol,
            sort_order: Dodopayments::PaymentListParams::SortOrder::OrSymbol,
            status: Dodopayments::PaymentListParams::Status::OrSymbol,
            statuses: T::Array[Dodopayments::IntentStatus::OrSymbol],
            subscription_id: String,
            total_amount_gte: Integer,
            total_amount_lte: Integer,
            upsell: T::Boolean,
            upsell_journey_id: String,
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
            T.all(Symbol, Dodopayments::PaymentListParams::BillingCountry)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        AF =
          T.let(
            :AF,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        AX =
          T.let(
            :AX,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        AL =
          T.let(
            :AL,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        DZ =
          T.let(
            :DZ,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        AS =
          T.let(
            :AS,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        AD =
          T.let(
            :AD,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        AO =
          T.let(
            :AO,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        AI =
          T.let(
            :AI,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        AQ =
          T.let(
            :AQ,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        AG =
          T.let(
            :AG,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        AR =
          T.let(
            :AR,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        AM =
          T.let(
            :AM,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        AW =
          T.let(
            :AW,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        AU =
          T.let(
            :AU,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        AT =
          T.let(
            :AT,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        AZ =
          T.let(
            :AZ,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        BS =
          T.let(
            :BS,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        BH =
          T.let(
            :BH,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        BD =
          T.let(
            :BD,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        BB =
          T.let(
            :BB,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        BY =
          T.let(
            :BY,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        BE =
          T.let(
            :BE,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        BZ =
          T.let(
            :BZ,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        BJ =
          T.let(
            :BJ,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        BM =
          T.let(
            :BM,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        BT =
          T.let(
            :BT,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        BO =
          T.let(
            :BO,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        BQ =
          T.let(
            :BQ,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        BA =
          T.let(
            :BA,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        BW =
          T.let(
            :BW,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        BV =
          T.let(
            :BV,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        BR =
          T.let(
            :BR,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        IO =
          T.let(
            :IO,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        BN =
          T.let(
            :BN,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        BG =
          T.let(
            :BG,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        BF =
          T.let(
            :BF,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        BI =
          T.let(
            :BI,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        KH =
          T.let(
            :KH,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        CM =
          T.let(
            :CM,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        CA =
          T.let(
            :CA,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        CV =
          T.let(
            :CV,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        KY =
          T.let(
            :KY,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        CF =
          T.let(
            :CF,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        TD =
          T.let(
            :TD,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        CL =
          T.let(
            :CL,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        CN =
          T.let(
            :CN,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        CX =
          T.let(
            :CX,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        CC =
          T.let(
            :CC,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        CO =
          T.let(
            :CO,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        KM =
          T.let(
            :KM,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        CG =
          T.let(
            :CG,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        CD =
          T.let(
            :CD,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        CK =
          T.let(
            :CK,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        CR =
          T.let(
            :CR,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        CI =
          T.let(
            :CI,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        HR =
          T.let(
            :HR,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        CU =
          T.let(
            :CU,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        CW =
          T.let(
            :CW,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        CY =
          T.let(
            :CY,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        CZ =
          T.let(
            :CZ,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        DK =
          T.let(
            :DK,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        DJ =
          T.let(
            :DJ,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        DM =
          T.let(
            :DM,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        DO =
          T.let(
            :DO,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        EC =
          T.let(
            :EC,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        EG =
          T.let(
            :EG,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        SV =
          T.let(
            :SV,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        GQ =
          T.let(
            :GQ,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        ER =
          T.let(
            :ER,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        EE =
          T.let(
            :EE,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        ET =
          T.let(
            :ET,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        FK =
          T.let(
            :FK,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        FO =
          T.let(
            :FO,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        FJ =
          T.let(
            :FJ,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        FI =
          T.let(
            :FI,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        FR =
          T.let(
            :FR,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        GF =
          T.let(
            :GF,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        PF =
          T.let(
            :PF,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        TF =
          T.let(
            :TF,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        GA =
          T.let(
            :GA,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        GM =
          T.let(
            :GM,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        GE =
          T.let(
            :GE,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        DE =
          T.let(
            :DE,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        GH =
          T.let(
            :GH,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        GI =
          T.let(
            :GI,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        GR =
          T.let(
            :GR,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        GL =
          T.let(
            :GL,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        GD =
          T.let(
            :GD,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        GP =
          T.let(
            :GP,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        GU =
          T.let(
            :GU,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        GT =
          T.let(
            :GT,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        GG =
          T.let(
            :GG,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        GN =
          T.let(
            :GN,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        GW =
          T.let(
            :GW,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        GY =
          T.let(
            :GY,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        HT =
          T.let(
            :HT,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        HM =
          T.let(
            :HM,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        VA =
          T.let(
            :VA,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        HN =
          T.let(
            :HN,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        HK =
          T.let(
            :HK,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        HU =
          T.let(
            :HU,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        IS =
          T.let(
            :IS,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        IN =
          T.let(
            :IN,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        ID =
          T.let(
            :ID,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        IR =
          T.let(
            :IR,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        IQ =
          T.let(
            :IQ,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        IE =
          T.let(
            :IE,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        IM =
          T.let(
            :IM,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        IL =
          T.let(
            :IL,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        IT =
          T.let(
            :IT,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        JM =
          T.let(
            :JM,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        JP =
          T.let(
            :JP,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        JE =
          T.let(
            :JE,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        JO =
          T.let(
            :JO,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        KZ =
          T.let(
            :KZ,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        KE =
          T.let(
            :KE,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        KI =
          T.let(
            :KI,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        KP =
          T.let(
            :KP,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        KR =
          T.let(
            :KR,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        KW =
          T.let(
            :KW,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        KG =
          T.let(
            :KG,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        LA =
          T.let(
            :LA,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        LV =
          T.let(
            :LV,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        LB =
          T.let(
            :LB,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        LS =
          T.let(
            :LS,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        LR =
          T.let(
            :LR,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        LY =
          T.let(
            :LY,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        LI =
          T.let(
            :LI,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        LT =
          T.let(
            :LT,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        LU =
          T.let(
            :LU,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        MO =
          T.let(
            :MO,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        MK =
          T.let(
            :MK,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        MG =
          T.let(
            :MG,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        MW =
          T.let(
            :MW,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        MY =
          T.let(
            :MY,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        MV =
          T.let(
            :MV,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        ML =
          T.let(
            :ML,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        MT =
          T.let(
            :MT,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        MH =
          T.let(
            :MH,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        MQ =
          T.let(
            :MQ,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        MR =
          T.let(
            :MR,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        MU =
          T.let(
            :MU,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        YT =
          T.let(
            :YT,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        MX =
          T.let(
            :MX,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        FM =
          T.let(
            :FM,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        MD =
          T.let(
            :MD,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        MC =
          T.let(
            :MC,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        MN =
          T.let(
            :MN,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        ME =
          T.let(
            :ME,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        MS =
          T.let(
            :MS,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        MA =
          T.let(
            :MA,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        MZ =
          T.let(
            :MZ,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        MM =
          T.let(
            :MM,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        NA =
          T.let(
            :NA,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        NR =
          T.let(
            :NR,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        NP =
          T.let(
            :NP,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        NL =
          T.let(
            :NL,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        NC =
          T.let(
            :NC,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        NZ =
          T.let(
            :NZ,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        NI =
          T.let(
            :NI,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        NE =
          T.let(
            :NE,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        NG =
          T.let(
            :NG,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        NU =
          T.let(
            :NU,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        NF =
          T.let(
            :NF,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        MP =
          T.let(
            :MP,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        NO =
          T.let(
            :NO,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        OM =
          T.let(
            :OM,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        PK =
          T.let(
            :PK,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        PW =
          T.let(
            :PW,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        PS =
          T.let(
            :PS,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        PA =
          T.let(
            :PA,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        PG =
          T.let(
            :PG,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        PY =
          T.let(
            :PY,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        PE =
          T.let(
            :PE,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        PH =
          T.let(
            :PH,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        PN =
          T.let(
            :PN,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        PL =
          T.let(
            :PL,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        PT =
          T.let(
            :PT,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        PR =
          T.let(
            :PR,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        QA =
          T.let(
            :QA,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        RE =
          T.let(
            :RE,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        RO =
          T.let(
            :RO,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        RU =
          T.let(
            :RU,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        RW =
          T.let(
            :RW,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        BL =
          T.let(
            :BL,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        SH =
          T.let(
            :SH,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        KN =
          T.let(
            :KN,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        LC =
          T.let(
            :LC,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        MF =
          T.let(
            :MF,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        PM =
          T.let(
            :PM,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        VC =
          T.let(
            :VC,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        WS =
          T.let(
            :WS,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        SM =
          T.let(
            :SM,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        ST =
          T.let(
            :ST,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        SA =
          T.let(
            :SA,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        SN =
          T.let(
            :SN,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        RS =
          T.let(
            :RS,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        SC =
          T.let(
            :SC,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        SL =
          T.let(
            :SL,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        SG =
          T.let(
            :SG,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        SX =
          T.let(
            :SX,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        SK =
          T.let(
            :SK,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        SI =
          T.let(
            :SI,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        SB =
          T.let(
            :SB,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        SO =
          T.let(
            :SO,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        ZA =
          T.let(
            :ZA,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        GS =
          T.let(
            :GS,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        SS =
          T.let(
            :SS,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        ES =
          T.let(
            :ES,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        LK =
          T.let(
            :LK,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        SD =
          T.let(
            :SD,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        SR =
          T.let(
            :SR,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        SJ =
          T.let(
            :SJ,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        SZ =
          T.let(
            :SZ,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        SE =
          T.let(
            :SE,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        CH =
          T.let(
            :CH,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        SY =
          T.let(
            :SY,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        TW =
          T.let(
            :TW,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        TJ =
          T.let(
            :TJ,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        TZ =
          T.let(
            :TZ,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        TH =
          T.let(
            :TH,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        TL =
          T.let(
            :TL,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        TG =
          T.let(
            :TG,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        TK =
          T.let(
            :TK,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        TO =
          T.let(
            :TO,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        TT =
          T.let(
            :TT,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        TN =
          T.let(
            :TN,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        TR =
          T.let(
            :TR,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        TM =
          T.let(
            :TM,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        TC =
          T.let(
            :TC,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        TV =
          T.let(
            :TV,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        UG =
          T.let(
            :UG,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        UA =
          T.let(
            :UA,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        AE =
          T.let(
            :AE,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        GB =
          T.let(
            :GB,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        UM =
          T.let(
            :UM,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        US =
          T.let(
            :US,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        UY =
          T.let(
            :UY,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        UZ =
          T.let(
            :UZ,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        VU =
          T.let(
            :VU,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        VE =
          T.let(
            :VE,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        VN =
          T.let(
            :VN,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        VG =
          T.let(
            :VG,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        VI =
          T.let(
            :VI,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        WF =
          T.let(
            :WF,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        EH =
          T.let(
            :EH,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        YE =
          T.let(
            :YE,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        ZM =
          T.let(
            :ZM,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )
        ZW =
          T.let(
            :ZW,
            Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Dodopayments::PaymentListParams::BillingCountry::TaggedSymbol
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
            T.all(Symbol, Dodopayments::PaymentListParams::Currency)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        AED =
          T.let(:AED, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        ALL =
          T.let(:ALL, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        AMD =
          T.let(:AMD, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        ANG =
          T.let(:ANG, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        AOA =
          T.let(:AOA, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        ARS =
          T.let(:ARS, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        AUD =
          T.let(:AUD, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        AWG =
          T.let(:AWG, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        AZN =
          T.let(:AZN, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        BAM =
          T.let(:BAM, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        BBD =
          T.let(:BBD, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        BDT =
          T.let(:BDT, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        BGN =
          T.let(:BGN, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        BHD =
          T.let(:BHD, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        BIF =
          T.let(:BIF, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        BMD =
          T.let(:BMD, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        BND =
          T.let(:BND, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        BOB =
          T.let(:BOB, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        BRL =
          T.let(:BRL, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        BSD =
          T.let(:BSD, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        BWP =
          T.let(:BWP, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        BYN =
          T.let(:BYN, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        BZD =
          T.let(:BZD, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        CAD =
          T.let(:CAD, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        CHF =
          T.let(:CHF, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        CLP =
          T.let(:CLP, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        CNY =
          T.let(:CNY, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        COP =
          T.let(:COP, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        CRC =
          T.let(:CRC, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        CUP =
          T.let(:CUP, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        CVE =
          T.let(:CVE, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        CZK =
          T.let(:CZK, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        DJF =
          T.let(:DJF, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        DKK =
          T.let(:DKK, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        DOP =
          T.let(:DOP, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        DZD =
          T.let(:DZD, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        EGP =
          T.let(:EGP, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        ETB =
          T.let(:ETB, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        EUR =
          T.let(:EUR, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        FJD =
          T.let(:FJD, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        FKP =
          T.let(:FKP, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        GBP =
          T.let(:GBP, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        GEL =
          T.let(:GEL, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        GHS =
          T.let(:GHS, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        GIP =
          T.let(:GIP, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        GMD =
          T.let(:GMD, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        GNF =
          T.let(:GNF, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        GTQ =
          T.let(:GTQ, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        GYD =
          T.let(:GYD, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        HKD =
          T.let(:HKD, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        HNL =
          T.let(:HNL, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        HRK =
          T.let(:HRK, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        HTG =
          T.let(:HTG, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        HUF =
          T.let(:HUF, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        IDR =
          T.let(:IDR, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        ILS =
          T.let(:ILS, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        INR =
          T.let(:INR, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        IQD =
          T.let(:IQD, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        JMD =
          T.let(:JMD, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        JOD =
          T.let(:JOD, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        JPY =
          T.let(:JPY, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        KES =
          T.let(:KES, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        KGS =
          T.let(:KGS, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        KHR =
          T.let(:KHR, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        KMF =
          T.let(:KMF, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        KRW =
          T.let(:KRW, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        KWD =
          T.let(:KWD, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        KYD =
          T.let(:KYD, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        KZT =
          T.let(:KZT, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        LAK =
          T.let(:LAK, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        LBP =
          T.let(:LBP, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        LKR =
          T.let(:LKR, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        LRD =
          T.let(:LRD, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        LSL =
          T.let(:LSL, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        LYD =
          T.let(:LYD, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        MAD =
          T.let(:MAD, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        MDL =
          T.let(:MDL, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        MGA =
          T.let(:MGA, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        MKD =
          T.let(:MKD, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        MMK =
          T.let(:MMK, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        MNT =
          T.let(:MNT, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        MOP =
          T.let(:MOP, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        MRU =
          T.let(:MRU, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        MUR =
          T.let(:MUR, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        MVR =
          T.let(:MVR, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        MWK =
          T.let(:MWK, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        MXN =
          T.let(:MXN, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        MYR =
          T.let(:MYR, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        MZN =
          T.let(:MZN, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        NAD =
          T.let(:NAD, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        NGN =
          T.let(:NGN, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        NIO =
          T.let(:NIO, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        NOK =
          T.let(:NOK, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        NPR =
          T.let(:NPR, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        NZD =
          T.let(:NZD, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        OMR =
          T.let(:OMR, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        PAB =
          T.let(:PAB, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        PEN =
          T.let(:PEN, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        PGK =
          T.let(:PGK, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        PHP =
          T.let(:PHP, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        PKR =
          T.let(:PKR, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        PLN =
          T.let(:PLN, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        PYG =
          T.let(:PYG, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        QAR =
          T.let(:QAR, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        RON =
          T.let(:RON, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        RSD =
          T.let(:RSD, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        RUB =
          T.let(:RUB, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        RWF =
          T.let(:RWF, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        SAR =
          T.let(:SAR, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        SBD =
          T.let(:SBD, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        SCR =
          T.let(:SCR, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        SEK =
          T.let(:SEK, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        SGD =
          T.let(:SGD, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        SHP =
          T.let(:SHP, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        SLE =
          T.let(:SLE, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        SLL =
          T.let(:SLL, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        SOS =
          T.let(:SOS, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        SRD =
          T.let(:SRD, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        SSP =
          T.let(:SSP, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        STN =
          T.let(:STN, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        SVC =
          T.let(:SVC, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        SZL =
          T.let(:SZL, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        THB =
          T.let(:THB, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        TND =
          T.let(:TND, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        TOP =
          T.let(:TOP, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        TRY =
          T.let(:TRY, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        TTD =
          T.let(:TTD, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        TWD =
          T.let(:TWD, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        TZS =
          T.let(:TZS, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        UAH =
          T.let(:UAH, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        UGX =
          T.let(:UGX, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        USD =
          T.let(:USD, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        UYU =
          T.let(:UYU, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        UZS =
          T.let(:UZS, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        VES =
          T.let(:VES, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        VND =
          T.let(:VND, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        VUV =
          T.let(:VUV, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        WST =
          T.let(:WST, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        XAF =
          T.let(:XAF, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        XCD =
          T.let(:XCD, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        XOF =
          T.let(:XOF, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        XPF =
          T.let(:XPF, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        YER =
          T.let(:YER, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        ZAR =
          T.let(:ZAR, Dodopayments::PaymentListParams::Currency::TaggedSymbol)
        ZMW =
          T.let(:ZMW, Dodopayments::PaymentListParams::Currency::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Dodopayments::PaymentListParams::Currency::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      # The field that sets the order of the list. The default is `created_at`. With no
      # `currency` filter, `amount` compares the stored USD equivalent of each payment,
      # at the exchange rate on the payment date. Thus two payments in one currency can
      # be in a different order than their `total_amount`, because the rates on their
      # dates are different. For some adaptive pricing payments, the stored value does
      # not include the adaptive pricing fee. With a `currency` filter, `amount`
      # compares `total_amount`. Payments with the same value are in `created_at` order,
      # then in `payment_id` order. These orders also follow `sort_order`.
      module SortBy
        extend Dodopayments::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Dodopayments::PaymentListParams::SortBy)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        CREATED_AT =
          T.let(
            :created_at,
            Dodopayments::PaymentListParams::SortBy::TaggedSymbol
          )
        AMOUNT =
          T.let(:amount, Dodopayments::PaymentListParams::SortBy::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Dodopayments::PaymentListParams::SortBy::TaggedSymbol]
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
            T.all(Symbol, Dodopayments::PaymentListParams::SortOrder)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        ASC =
          T.let(:asc, Dodopayments::PaymentListParams::SortOrder::TaggedSymbol)
        DESC =
          T.let(:desc, Dodopayments::PaymentListParams::SortOrder::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Dodopayments::PaymentListParams::SortOrder::TaggedSymbol]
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
            T.all(Symbol, Dodopayments::PaymentListParams::Status)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        SUCCEEDED =
          T.let(
            :succeeded,
            Dodopayments::PaymentListParams::Status::TaggedSymbol
          )
        FAILED =
          T.let(:failed, Dodopayments::PaymentListParams::Status::TaggedSymbol)
        CANCELLED =
          T.let(
            :cancelled,
            Dodopayments::PaymentListParams::Status::TaggedSymbol
          )
        PROCESSING =
          T.let(
            :processing,
            Dodopayments::PaymentListParams::Status::TaggedSymbol
          )
        REQUIRES_CUSTOMER_ACTION =
          T.let(
            :requires_customer_action,
            Dodopayments::PaymentListParams::Status::TaggedSymbol
          )
        REQUIRES_MERCHANT_ACTION =
          T.let(
            :requires_merchant_action,
            Dodopayments::PaymentListParams::Status::TaggedSymbol
          )
        REQUIRES_PAYMENT_METHOD =
          T.let(
            :requires_payment_method,
            Dodopayments::PaymentListParams::Status::TaggedSymbol
          )
        REQUIRES_CONFIRMATION =
          T.let(
            :requires_confirmation,
            Dodopayments::PaymentListParams::Status::TaggedSymbol
          )
        REQUIRES_CAPTURE =
          T.let(
            :requires_capture,
            Dodopayments::PaymentListParams::Status::TaggedSymbol
          )
        PARTIALLY_CAPTURED =
          T.let(
            :partially_captured,
            Dodopayments::PaymentListParams::Status::TaggedSymbol
          )
        PARTIALLY_CAPTURED_AND_CAPTURABLE =
          T.let(
            :partially_captured_and_capturable,
            Dodopayments::PaymentListParams::Status::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[Dodopayments::PaymentListParams::Status::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end

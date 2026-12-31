# frozen_string_literal: true

module Dodopayments
  module Models
    # @see Dodopayments::Resources::Payments#list
    class PaymentListParams < Dodopayments::Internal::Type::BaseModel
      extend Dodopayments::Internal::Type::RequestParameters::Converter
      include Dodopayments::Internal::Type::RequestParameters

      # @!attribute billing_country
      #   Filter by the billing country. Each payment in the list has one of these
      #   countries.
      #
      #   @return [Array<Symbol, Dodopayments::Models::PaymentListParams::BillingCountry>, nil]
      optional :billing_country,
               -> { Dodopayments::Internal::Type::ArrayOf[enum: Dodopayments::PaymentListParams::BillingCountry] }

      # @!attribute brand_id
      #   filter by Brand id
      #
      #   @return [String, nil]
      optional :brand_id, String

      # @!attribute card_network
      #   Filter by the card network, for example `Visa` or `Mastercard`. The filter
      #   ignores the case of letters. Each payment in the list has one of these networks.
      #
      #   @return [Array<String>, nil]
      optional :card_network, Dodopayments::Internal::Type::ArrayOf[String]

      # @!attribute created_at_gte
      #   Get events after this created time
      #
      #   @return [Time, nil]
      optional :created_at_gte, Time

      # @!attribute created_at_lte
      #   Get events created before this time
      #
      #   @return [Time, nil]
      optional :created_at_lte, Time

      # @!attribute currency
      #   Filter by currency
      #
      #   @return [Symbol, Dodopayments::Models::PaymentListParams::Currency, nil]
      optional :currency, enum: -> { Dodopayments::PaymentListParams::Currency }

      # @!attribute customer_id
      #   Filter by customer id
      #
      #   @return [String, nil]
      optional :customer_id, String

      # @!attribute has_dispute
      #   With `true`, the list has only the payments with a minimum of one dispute. With
      #   `false`, the list has only the payments with no dispute.
      #
      #   @return [Boolean, nil]
      optional :has_dispute, Dodopayments::Internal::Type::Boolean

      # @!attribute has_refund
      #   With `true`, the list has only the payments with a minimum of one succeeded
      #   refund. With `false`, the list has only the payments with no succeeded refund.
      #
      #   @return [Boolean, nil]
      optional :has_refund, Dodopayments::Internal::Type::Boolean

      # @!attribute page_number
      #   Page number default is 0. Capped to bound OFFSET-based deep pagination, which
      #   forces Postgres to scan and discard every preceding row.
      #
      #   @return [Integer, nil]
      optional :page_number, Integer

      # @!attribute page_size
      #   Page size default is 10 max is 100
      #
      #   @return [Integer, nil]
      optional :page_size, Integer

      # @!attribute payment_method_type
      #   Filter by the payment method type, for example `credit`, `apple_pay` or
      #   `upi_collect`. Each payment in the list has one of these types.
      #
      #   @return [Array<String>, nil]
      optional :payment_method_type, Dodopayments::Internal::Type::ArrayOf[String]

      # @!attribute product_id
      #   Filter by product id
      #
      #   @return [String, nil]
      optional :product_id, String

      # @!attribute q
      #   Find the payments that contain this text in the payment id, the metadata, or the
      #   id, name or email of the customer. The text has 3 to 100 characters.
      #
      #   @return [String, nil]
      optional :q, String

      # @!attribute sort_by
      #   The field that sets the order of the list. The default is `created_at`. With no
      #   `currency` filter, `amount` compares the stored USD equivalent of each payment,
      #   at the exchange rate on the payment date. Thus two payments in one currency can
      #   be in a different order than their `total_amount`, because the rates on their
      #   dates are different. For some adaptive pricing payments, the stored value does
      #   not include the adaptive pricing fee. With a `currency` filter, `amount`
      #   compares `total_amount`. Payments with the same value are in `created_at` order,
      #   then in `payment_id` order. These orders also follow `sort_order`.
      #
      #   @return [Symbol, Dodopayments::Models::PaymentListParams::SortBy, nil]
      optional :sort_by, enum: -> { Dodopayments::PaymentListParams::SortBy }

      # @!attribute sort_order
      #   The direction of the sort. The default is `desc`.
      #
      #   @return [Symbol, Dodopayments::Models::PaymentListParams::SortOrder, nil]
      optional :sort_order, enum: -> { Dodopayments::PaymentListParams::SortOrder }

      # @!attribute status
      #   Filter by status
      #
      #   @return [Symbol, Dodopayments::Models::PaymentListParams::Status, nil]
      optional :status, enum: -> { Dodopayments::PaymentListParams::Status }

      # @!attribute statuses
      #   Filter by more than one status. Each payment in the list has one of these
      #   statuses. With `status`, each payment must also have that status.
      #
      #   @return [Array<Symbol, Dodopayments::Models::IntentStatus>, nil]
      optional :statuses, -> { Dodopayments::Internal::Type::ArrayOf[enum: Dodopayments::IntentStatus] }

      # @!attribute subscription_id
      #   Filter by subscription id
      #
      #   @return [String, nil]
      optional :subscription_id, String

      # @!attribute total_amount_gte
      #   Get the payments with a `total_amount` that is equal to or more than this value,
      #   in the smallest unit of the payment currency.
      #
      #   @return [Integer, nil]
      optional :total_amount_gte, Integer

      # @!attribute total_amount_lte
      #   Get the payments with a `total_amount` that is equal to or less than this value,
      #   in the smallest unit of the payment currency.
      #
      #   @return [Integer, nil]
      optional :total_amount_lte, Integer

      # @!attribute upsell
      #   With `true`, the list has only the payments of accepted upsell offers. With
      #   `false`, the list has only the other payments.
      #
      #   @return [Boolean, nil]
      optional :upsell, Dodopayments::Internal::Type::Boolean

      # @!attribute upsell_journey_id
      #   Filter by the upsell journey. The list has each payment of its offers, also a
      #   failed one. It does not have the first payment of the journey.
      #
      #   @return [String, nil]
      optional :upsell_journey_id, String

      # @!method initialize(billing_country: nil, brand_id: nil, card_network: nil, created_at_gte: nil, created_at_lte: nil, currency: nil, customer_id: nil, has_dispute: nil, has_refund: nil, page_number: nil, page_size: nil, payment_method_type: nil, product_id: nil, q: nil, sort_by: nil, sort_order: nil, status: nil, statuses: nil, subscription_id: nil, total_amount_gte: nil, total_amount_lte: nil, upsell: nil, upsell_journey_id: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::PaymentListParams} for more details.
      #
      #   @param billing_country [Array<Symbol, Dodopayments::Models::PaymentListParams::BillingCountry>] Filter by the billing country. Each payment in the list has one of these countri
      #
      #   @param brand_id [String] filter by Brand id
      #
      #   @param card_network [Array<String>] Filter by the card network, for example `Visa` or `Mastercard`. The filter ignor
      #
      #   @param created_at_gte [Time] Get events after this created time
      #
      #   @param created_at_lte [Time] Get events created before this time
      #
      #   @param currency [Symbol, Dodopayments::Models::PaymentListParams::Currency] Filter by currency
      #
      #   @param customer_id [String] Filter by customer id
      #
      #   @param has_dispute [Boolean] With `true`, the list has only the payments with a minimum of one dispute.
      #
      #   @param has_refund [Boolean] With `true`, the list has only the payments with a minimum of one succeeded refu
      #
      #   @param page_number [Integer] Page number default is 0. Capped to bound OFFSET-based deep pagination,
      #
      #   @param page_size [Integer] Page size default is 10 max is 100
      #
      #   @param payment_method_type [Array<String>] Filter by the payment method type, for example `credit`, `apple_pay` or `upi_col
      #
      #   @param product_id [String] Filter by product id
      #
      #   @param q [String] Find the payments that contain this text in the payment id, the metadata, or the
      #
      #   @param sort_by [Symbol, Dodopayments::Models::PaymentListParams::SortBy] The field that sets the order of the list. The default is `created_at`.
      #
      #   @param sort_order [Symbol, Dodopayments::Models::PaymentListParams::SortOrder] The direction of the sort. The default is `desc`.
      #
      #   @param status [Symbol, Dodopayments::Models::PaymentListParams::Status] Filter by status
      #
      #   @param statuses [Array<Symbol, Dodopayments::Models::IntentStatus>] Filter by more than one status. Each payment in the list has one of these status
      #
      #   @param subscription_id [String] Filter by subscription id
      #
      #   @param total_amount_gte [Integer] Get the payments with a `total_amount` that is equal to or more than this value,
      #
      #   @param total_amount_lte [Integer] Get the payments with a `total_amount` that is equal to or less than this value,
      #
      #   @param upsell [Boolean] With `true`, the list has only the payments of accepted upsell offers.
      #
      #   @param upsell_journey_id [String] Filter by the upsell journey. The list has each payment of its offers, also a fa
      #
      #   @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}]

      # ISO country code alpha2 variant
      module BillingCountry
        extend Dodopayments::Internal::Type::Enum

        AF = :AF
        AX = :AX
        AL = :AL
        DZ = :DZ
        AS = :AS
        AD = :AD
        AO = :AO
        AI = :AI
        AQ = :AQ
        AG = :AG
        AR = :AR
        AM = :AM
        AW = :AW
        AU = :AU
        AT = :AT
        AZ = :AZ
        BS = :BS
        BH = :BH
        BD = :BD
        BB = :BB
        BY = :BY
        BE = :BE
        BZ = :BZ
        BJ = :BJ
        BM = :BM
        BT = :BT
        BO = :BO
        BQ = :BQ
        BA = :BA
        BW = :BW
        BV = :BV
        BR = :BR
        IO = :IO
        BN = :BN
        BG = :BG
        BF = :BF
        BI = :BI
        KH = :KH
        CM = :CM
        CA = :CA
        CV = :CV
        KY = :KY
        CF = :CF
        TD = :TD
        CL = :CL
        CN = :CN
        CX = :CX
        CC = :CC
        CO = :CO
        KM = :KM
        CG = :CG
        CD = :CD
        CK = :CK
        CR = :CR
        CI = :CI
        HR = :HR
        CU = :CU
        CW = :CW
        CY = :CY
        CZ = :CZ
        DK = :DK
        DJ = :DJ
        DM = :DM
        DO = :DO
        EC = :EC
        EG = :EG
        SV = :SV
        GQ = :GQ
        ER = :ER
        EE = :EE
        ET = :ET
        FK = :FK
        FO = :FO
        FJ = :FJ
        FI = :FI
        FR = :FR
        GF = :GF
        PF = :PF
        TF = :TF
        GA = :GA
        GM = :GM
        GE = :GE
        DE = :DE
        GH = :GH
        GI = :GI
        GR = :GR
        GL = :GL
        GD = :GD
        GP = :GP
        GU = :GU
        GT = :GT
        GG = :GG
        GN = :GN
        GW = :GW
        GY = :GY
        HT = :HT
        HM = :HM
        VA = :VA
        HN = :HN
        HK = :HK
        HU = :HU
        IS = :IS
        IN = :IN
        ID = :ID
        IR = :IR
        IQ = :IQ
        IE = :IE
        IM = :IM
        IL = :IL
        IT = :IT
        JM = :JM
        JP = :JP
        JE = :JE
        JO = :JO
        KZ = :KZ
        KE = :KE
        KI = :KI
        KP = :KP
        KR = :KR
        KW = :KW
        KG = :KG
        LA = :LA
        LV = :LV
        LB = :LB
        LS = :LS
        LR = :LR
        LY = :LY
        LI = :LI
        LT = :LT
        LU = :LU
        MO = :MO
        MK = :MK
        MG = :MG
        MW = :MW
        MY = :MY
        MV = :MV
        ML = :ML
        MT = :MT
        MH = :MH
        MQ = :MQ
        MR = :MR
        MU = :MU
        YT = :YT
        MX = :MX
        FM = :FM
        MD = :MD
        MC = :MC
        MN = :MN
        ME = :ME
        MS = :MS
        MA = :MA
        MZ = :MZ
        MM = :MM
        NA = :NA
        NR = :NR
        NP = :NP
        NL = :NL
        NC = :NC
        NZ = :NZ
        NI = :NI
        NE = :NE
        NG = :NG
        NU = :NU
        NF = :NF
        MP = :MP
        NO = :NO
        OM = :OM
        PK = :PK
        PW = :PW
        PS = :PS
        PA = :PA
        PG = :PG
        PY = :PY
        PE = :PE
        PH = :PH
        PN = :PN
        PL = :PL
        PT = :PT
        PR = :PR
        QA = :QA
        RE = :RE
        RO = :RO
        RU = :RU
        RW = :RW
        BL = :BL
        SH = :SH
        KN = :KN
        LC = :LC
        MF = :MF
        PM = :PM
        VC = :VC
        WS = :WS
        SM = :SM
        ST = :ST
        SA = :SA
        SN = :SN
        RS = :RS
        SC = :SC
        SL = :SL
        SG = :SG
        SX = :SX
        SK = :SK
        SI = :SI
        SB = :SB
        SO = :SO
        ZA = :ZA
        GS = :GS
        SS = :SS
        ES = :ES
        LK = :LK
        SD = :SD
        SR = :SR
        SJ = :SJ
        SZ = :SZ
        SE = :SE
        CH = :CH
        SY = :SY
        TW = :TW
        TJ = :TJ
        TZ = :TZ
        TH = :TH
        TL = :TL
        TG = :TG
        TK = :TK
        TO = :TO
        TT = :TT
        TN = :TN
        TR = :TR
        TM = :TM
        TC = :TC
        TV = :TV
        UG = :UG
        UA = :UA
        AE = :AE
        GB = :GB
        UM = :UM
        US = :US
        UY = :UY
        UZ = :UZ
        VU = :VU
        VE = :VE
        VN = :VN
        VG = :VG
        VI = :VI
        WF = :WF
        EH = :EH
        YE = :YE
        ZM = :ZM
        ZW = :ZW

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # Filter by currency
      module Currency
        extend Dodopayments::Internal::Type::Enum

        AED = :AED
        ALL = :ALL
        AMD = :AMD
        ANG = :ANG
        AOA = :AOA
        ARS = :ARS
        AUD = :AUD
        AWG = :AWG
        AZN = :AZN
        BAM = :BAM
        BBD = :BBD
        BDT = :BDT
        BGN = :BGN
        BHD = :BHD
        BIF = :BIF
        BMD = :BMD
        BND = :BND
        BOB = :BOB
        BRL = :BRL
        BSD = :BSD
        BWP = :BWP
        BYN = :BYN
        BZD = :BZD
        CAD = :CAD
        CHF = :CHF
        CLP = :CLP
        CNY = :CNY
        COP = :COP
        CRC = :CRC
        CUP = :CUP
        CVE = :CVE
        CZK = :CZK
        DJF = :DJF
        DKK = :DKK
        DOP = :DOP
        DZD = :DZD
        EGP = :EGP
        ETB = :ETB
        EUR = :EUR
        FJD = :FJD
        FKP = :FKP
        GBP = :GBP
        GEL = :GEL
        GHS = :GHS
        GIP = :GIP
        GMD = :GMD
        GNF = :GNF
        GTQ = :GTQ
        GYD = :GYD
        HKD = :HKD
        HNL = :HNL
        HRK = :HRK
        HTG = :HTG
        HUF = :HUF
        IDR = :IDR
        ILS = :ILS
        INR = :INR
        IQD = :IQD
        JMD = :JMD
        JOD = :JOD
        JPY = :JPY
        KES = :KES
        KGS = :KGS
        KHR = :KHR
        KMF = :KMF
        KRW = :KRW
        KWD = :KWD
        KYD = :KYD
        KZT = :KZT
        LAK = :LAK
        LBP = :LBP
        LKR = :LKR
        LRD = :LRD
        LSL = :LSL
        LYD = :LYD
        MAD = :MAD
        MDL = :MDL
        MGA = :MGA
        MKD = :MKD
        MMK = :MMK
        MNT = :MNT
        MOP = :MOP
        MRU = :MRU
        MUR = :MUR
        MVR = :MVR
        MWK = :MWK
        MXN = :MXN
        MYR = :MYR
        MZN = :MZN
        NAD = :NAD
        NGN = :NGN
        NIO = :NIO
        NOK = :NOK
        NPR = :NPR
        NZD = :NZD
        OMR = :OMR
        PAB = :PAB
        PEN = :PEN
        PGK = :PGK
        PHP = :PHP
        PKR = :PKR
        PLN = :PLN
        PYG = :PYG
        QAR = :QAR
        RON = :RON
        RSD = :RSD
        RUB = :RUB
        RWF = :RWF
        SAR = :SAR
        SBD = :SBD
        SCR = :SCR
        SEK = :SEK
        SGD = :SGD
        SHP = :SHP
        SLE = :SLE
        SLL = :SLL
        SOS = :SOS
        SRD = :SRD
        SSP = :SSP
        STN = :STN
        SVC = :SVC
        SZL = :SZL
        THB = :THB
        TND = :TND
        TOP = :TOP
        TRY = :TRY
        TTD = :TTD
        TWD = :TWD
        TZS = :TZS
        UAH = :UAH
        UGX = :UGX
        USD = :USD
        UYU = :UYU
        UZS = :UZS
        VES = :VES
        VND = :VND
        VUV = :VUV
        WST = :WST
        XAF = :XAF
        XCD = :XCD
        XOF = :XOF
        XPF = :XPF
        YER = :YER
        ZAR = :ZAR
        ZMW = :ZMW

        # @!method self.values
        #   @return [Array<Symbol>]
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

        CREATED_AT = :created_at
        AMOUNT = :amount

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # The direction of the sort. The default is `desc`.
      module SortOrder
        extend Dodopayments::Internal::Type::Enum

        ASC = :asc
        DESC = :desc

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # Filter by status
      module Status
        extend Dodopayments::Internal::Type::Enum

        SUCCEEDED = :succeeded
        FAILED = :failed
        CANCELLED = :cancelled
        PROCESSING = :processing
        REQUIRES_CUSTOMER_ACTION = :requires_customer_action
        REQUIRES_MERCHANT_ACTION = :requires_merchant_action
        REQUIRES_PAYMENT_METHOD = :requires_payment_method
        REQUIRES_CONFIRMATION = :requires_confirmation
        REQUIRES_CAPTURE = :requires_capture
        PARTIALLY_CAPTURED = :partially_captured
        PARTIALLY_CAPTURED_AND_CAPTURABLE = :partially_captured_and_capturable

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end

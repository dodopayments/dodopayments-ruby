# frozen_string_literal: true

module Dodopayments
  module Models
    # @see Dodopayments::Resources::Disputes#list
    class DisputeListParams < Dodopayments::Internal::Type::BaseModel
      extend Dodopayments::Internal::Type::RequestParameters::Converter
      include Dodopayments::Internal::Type::RequestParameters

      # @!attribute amount_gte
      #   Get the disputes with an `amount` that is equal to or more than this value, in
      #   the smallest unit of the dispute currency.
      #
      #   @return [Integer, nil]
      optional :amount_gte, Integer

      # @!attribute amount_lte
      #   Get the disputes with an `amount` that is equal to or less than this value, in
      #   the smallest unit of the dispute currency.
      #
      #   @return [Integer, nil]
      optional :amount_lte, Integer

      # @!attribute billing_country
      #   Filter by the billing country of the disputed payment. Each dispute in the list
      #   is for a payment with one of these countries.
      #
      #   @return [Array<Symbol, Dodopayments::Models::DisputeListParams::BillingCountry>, nil]
      optional :billing_country,
               -> { Dodopayments::Internal::Type::ArrayOf[enum: Dodopayments::DisputeListParams::BillingCountry] }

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
      #   Filter by the currency of the disputed amount.
      #
      #   @return [Symbol, Dodopayments::Models::DisputeListParams::Currency, nil]
      optional :currency, enum: -> { Dodopayments::DisputeListParams::Currency }

      # @!attribute customer_id
      #   Filter by customer_id
      #
      #   @return [String, nil]
      optional :customer_id, String

      # @!attribute dispute_stage
      #   Filter by dispute stage
      #
      #   @return [Symbol, Dodopayments::Models::DisputeListParams::DisputeStage, nil]
      optional :dispute_stage, enum: -> { Dodopayments::DisputeListParams::DisputeStage }

      # @!attribute dispute_stages
      #   Filter by more than one stage. Each dispute in the list has one of these stages.
      #   With `dispute_stage`, each dispute must also have that stage.
      #
      #   @return [Array<Symbol, Dodopayments::Models::DisputeStage>, nil]
      optional :dispute_stages, -> { Dodopayments::Internal::Type::ArrayOf[enum: Dodopayments::DisputeStage] }

      # @!attribute dispute_status
      #   Filter by dispute status
      #
      #   @return [Symbol, Dodopayments::Models::DisputeListParams::DisputeStatus, nil]
      optional :dispute_status, enum: -> { Dodopayments::DisputeListParams::DisputeStatus }

      # @!attribute dispute_statuses
      #   Filter by more than one status. Each dispute in the list has one of these
      #   statuses. With `dispute_status`, each dispute must also have that status.
      #
      #   @return [Array<Symbol, Dodopayments::Models::DisputeStatus>, nil]
      optional :dispute_statuses,
               -> { Dodopayments::Internal::Type::ArrayOf[enum: Dodopayments::DisputeStatus] }

      # @!attribute page_number
      #   Page number default is 0
      #
      #   @return [Integer, nil]
      optional :page_number, Integer

      # @!attribute page_size
      #   Page size default is 10 max is 100
      #
      #   @return [Integer, nil]
      optional :page_size, Integer

      # @!attribute sort_by
      #   The column that sets the order. The default is `created_at`. With `respond_by`,
      #   open disputes are first, then the deadline in the direction of `sort_order`. To
      #   show the nearest deadline first, send `sort_order=asc`.
      #
      #   @return [Symbol, Dodopayments::Models::DisputeListParams::SortBy, nil]
      optional :sort_by, enum: -> { Dodopayments::DisputeListParams::SortBy }

      # @!attribute sort_order
      #   The sort direction. The default is `desc`.
      #
      #   @return [Symbol, Dodopayments::Models::DisputeListParams::SortOrder, nil]
      optional :sort_order, enum: -> { Dodopayments::DisputeListParams::SortOrder }

      # @!method initialize(amount_gte: nil, amount_lte: nil, billing_country: nil, created_at_gte: nil, created_at_lte: nil, currency: nil, customer_id: nil, dispute_stage: nil, dispute_stages: nil, dispute_status: nil, dispute_statuses: nil, page_number: nil, page_size: nil, sort_by: nil, sort_order: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::DisputeListParams} for more details.
      #
      #   @param amount_gte [Integer] Get the disputes with an `amount` that is equal to or more than this value, in t
      #
      #   @param amount_lte [Integer] Get the disputes with an `amount` that is equal to or less than this value, in t
      #
      #   @param billing_country [Array<Symbol, Dodopayments::Models::DisputeListParams::BillingCountry>] Filter by the billing country of the disputed payment. Each dispute in the list
      #
      #   @param created_at_gte [Time] Get events after this created time
      #
      #   @param created_at_lte [Time] Get events created before this time
      #
      #   @param currency [Symbol, Dodopayments::Models::DisputeListParams::Currency] Filter by the currency of the disputed amount.
      #
      #   @param customer_id [String] Filter by customer_id
      #
      #   @param dispute_stage [Symbol, Dodopayments::Models::DisputeListParams::DisputeStage] Filter by dispute stage
      #
      #   @param dispute_stages [Array<Symbol, Dodopayments::Models::DisputeStage>] Filter by more than one stage. Each dispute in the list has one of these stages.
      #
      #   @param dispute_status [Symbol, Dodopayments::Models::DisputeListParams::DisputeStatus] Filter by dispute status
      #
      #   @param dispute_statuses [Array<Symbol, Dodopayments::Models::DisputeStatus>] Filter by more than one status. Each dispute in the list has one of these status
      #
      #   @param page_number [Integer] Page number default is 0
      #
      #   @param page_size [Integer] Page size default is 10 max is 100
      #
      #   @param sort_by [Symbol, Dodopayments::Models::DisputeListParams::SortBy] The column that sets the order. The default is `created_at`. With `respond_by`,
      #
      #   @param sort_order [Symbol, Dodopayments::Models::DisputeListParams::SortOrder] The sort direction. The default is `desc`.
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

      # Filter by the currency of the disputed amount.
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

      # Filter by dispute stage
      module DisputeStage
        extend Dodopayments::Internal::Type::Enum

        PRE_DISPUTE = :pre_dispute
        DISPUTE = :dispute
        PRE_ARBITRATION = :pre_arbitration

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # Filter by dispute status
      module DisputeStatus
        extend Dodopayments::Internal::Type::Enum

        DISPUTE_OPENED = :dispute_opened
        DISPUTE_EXPIRED = :dispute_expired
        DISPUTE_ACCEPTED = :dispute_accepted
        DISPUTE_CANCELLED = :dispute_cancelled
        DISPUTE_CHALLENGED = :dispute_challenged
        DISPUTE_WON = :dispute_won
        DISPUTE_LOST = :dispute_lost

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # The column that sets the order. The default is `created_at`. With `respond_by`,
      # open disputes are first, then the deadline in the direction of `sort_order`. To
      # show the nearest deadline first, send `sort_order=asc`.
      module SortBy
        extend Dodopayments::Internal::Type::Enum

        CREATED_AT = :created_at
        RESPOND_BY = :respond_by

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # The sort direction. The default is `desc`.
      module SortOrder
        extend Dodopayments::Internal::Type::Enum

        ASC = :asc
        DESC = :desc

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end

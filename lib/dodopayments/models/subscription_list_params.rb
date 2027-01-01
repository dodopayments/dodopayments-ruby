# frozen_string_literal: true

module Dodopayments
  module Models
    # @see Dodopayments::Resources::Subscriptions#list
    class SubscriptionListParams < Dodopayments::Internal::Type::BaseModel
      extend Dodopayments::Internal::Type::RequestParameters::Converter
      include Dodopayments::Internal::Type::RequestParameters

      # @!attribute billing_country
      #   Filter by the billing country. Each subscription in the list has one of these
      #   countries.
      #
      #   @return [Array<Symbol, Dodopayments::Models::SubscriptionListParams::BillingCountry>, nil]
      optional :billing_country,
               -> { Dodopayments::Internal::Type::ArrayOf[enum: Dodopayments::SubscriptionListParams::BillingCountry] }

      # @!attribute brand_id
      #   filter by Brand id
      #
      #   @return [String, nil]
      optional :brand_id, String

      # @!attribute cancel_at_next_billing_date
      #   Filter by cancel_at_next_billing_date (subscriptions scheduled for cancellation)
      #
      #   @return [Boolean, nil]
      optional :cancel_at_next_billing_date, Dodopayments::Internal::Type::Boolean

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
      #   @return [Symbol, Dodopayments::Models::SubscriptionListParams::Currency, nil]
      optional :currency, enum: -> { Dodopayments::SubscriptionListParams::Currency }

      # @!attribute customer_id
      #   Filter by customer id
      #
      #   @return [String, nil]
      optional :customer_id, String

      # @!attribute in_trial
      #   Filter by the trial. `true` gives the subscriptions with a trial that runs now:
      #   `status` is `active` and `trial_end` is after the current time. `false` gives
      #   all other subscriptions. For a business with a very large number of
      #   subscriptions, `false` can use all of the time of a list query. Then add a
      #   filter, for example `created_at_gte`.
      #
      #   @return [Boolean, nil]
      optional :in_trial, Dodopayments::Internal::Type::Boolean

      # @!attribute locale
      #   Shows the translated name, description and unit of the catalog entities in this
      #   locale. The value must be a code from `GET /locales`, for example `fr`. A field
      #   with no translation, an unknown code, or no code shows the base text.
      #
      #   Do not send a text from a localized response back in a create or update request.
      #   The base text then changes to the translated text.
      #
      #   @return [String, nil]
      optional :locale, String

      # @!attribute next_billing_date_gte
      #   Get the subscriptions with a next billing date at or after this time
      #
      #   @return [Time, nil]
      optional :next_billing_date_gte, Time

      # @!attribute next_billing_date_lte
      #   Get the subscriptions with a next billing date at or before this time
      #
      #   @return [Time, nil]
      optional :next_billing_date_lte, Time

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

      # @!attribute payment_frequency_interval
      #   Filter by the payment interval, for example `Month` or `Year`. Each subscription
      #   in the list has one of these intervals.
      #
      #   @return [Array<Symbol, Dodopayments::Models::SubscriptionListParams::PaymentFrequencyInterval>, nil]
      optional :payment_frequency_interval,
               -> { Dodopayments::Internal::Type::ArrayOf[enum: Dodopayments::SubscriptionListParams::PaymentFrequencyInterval] }

      # @!attribute product_id
      #   Filter by product id
      #
      #   @return [String, nil]
      optional :product_id, String

      # @!attribute q
      #   Find the subscriptions that contain this text in the subscription id, the
      #   metadata, or the id, name or email of the customer. The text has 3 to 100
      #   characters.
      #
      #   @return [String, nil]
      optional :q, String

      # @!attribute recurring_pre_tax_amount_gte
      #   Get the subscriptions with a `recurring_pre_tax_amount` that is equal to or more
      #   than this value, in the smallest unit of the subscription currency.
      #
      #   @return [Integer, nil]
      optional :recurring_pre_tax_amount_gte, Integer

      # @!attribute recurring_pre_tax_amount_lte
      #   Get the subscriptions with a `recurring_pre_tax_amount` that is equal to or less
      #   than this value, in the smallest unit of the subscription currency.
      #
      #   @return [Integer, nil]
      optional :recurring_pre_tax_amount_lte, Integer

      # @!attribute sort_by
      #   The field that sets the order of the list. The default is `created_at`. `amount`
      #   compares `recurring_pre_tax_amount`, and it needs a `currency` filter.
      #   Subscriptions with the same value are in `created_at` order, then in
      #   `subscription_id` order. These orders also follow `sort_order`.
      #
      #   @return [Symbol, Dodopayments::Models::SubscriptionListParams::SortBy, nil]
      optional :sort_by, enum: -> { Dodopayments::SubscriptionListParams::SortBy }

      # @!attribute sort_order
      #   The direction of the sort. The default is `desc`.
      #
      #   @return [Symbol, Dodopayments::Models::SubscriptionListParams::SortOrder, nil]
      optional :sort_order, enum: -> { Dodopayments::SubscriptionListParams::SortOrder }

      # @!attribute status
      #   Filter by status
      #
      #   @return [Symbol, Dodopayments::Models::SubscriptionListParams::Status, nil]
      optional :status, enum: -> { Dodopayments::SubscriptionListParams::Status }

      # @!attribute statuses
      #   Filter by more than one status. Each subscription in the list has one of these
      #   statuses. With `status`, each subscription must also have that status.
      #
      #   @return [Array<Symbol, Dodopayments::Models::SubscriptionStatus>, nil]
      optional :statuses, -> { Dodopayments::Internal::Type::ArrayOf[enum: Dodopayments::SubscriptionStatus] }

      # @!method initialize(billing_country: nil, brand_id: nil, cancel_at_next_billing_date: nil, created_at_gte: nil, created_at_lte: nil, currency: nil, customer_id: nil, in_trial: nil, locale: nil, next_billing_date_gte: nil, next_billing_date_lte: nil, page_number: nil, page_size: nil, payment_frequency_interval: nil, product_id: nil, q: nil, recurring_pre_tax_amount_gte: nil, recurring_pre_tax_amount_lte: nil, sort_by: nil, sort_order: nil, status: nil, statuses: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::SubscriptionListParams} for more details.
      #
      #   @param billing_country [Array<Symbol, Dodopayments::Models::SubscriptionListParams::BillingCountry>] Filter by the billing country. Each subscription in the list has one of these co
      #
      #   @param brand_id [String] filter by Brand id
      #
      #   @param cancel_at_next_billing_date [Boolean] Filter by cancel_at_next_billing_date (subscriptions scheduled for cancellation)
      #
      #   @param created_at_gte [Time] Get events after this created time
      #
      #   @param created_at_lte [Time] Get events created before this time
      #
      #   @param currency [Symbol, Dodopayments::Models::SubscriptionListParams::Currency] Filter by currency
      #
      #   @param customer_id [String] Filter by customer id
      #
      #   @param in_trial [Boolean] Filter by the trial. `true` gives the subscriptions with a trial that runs now:
      #
      #   @param locale [String] Shows the translated name, description and unit of the catalog entities in this
      #
      #   @param next_billing_date_gte [Time] Get the subscriptions with a next billing date at or after this time
      #
      #   @param next_billing_date_lte [Time] Get the subscriptions with a next billing date at or before this time
      #
      #   @param page_number [Integer] Page number default is 0
      #
      #   @param page_size [Integer] Page size default is 10 max is 100
      #
      #   @param payment_frequency_interval [Array<Symbol, Dodopayments::Models::SubscriptionListParams::PaymentFrequencyInterval>] Filter by the payment interval, for example `Month` or `Year`. Each subscription
      #
      #   @param product_id [String] Filter by product id
      #
      #   @param q [String] Find the subscriptions that contain this text in the subscription id, the metada
      #
      #   @param recurring_pre_tax_amount_gte [Integer] Get the subscriptions with a `recurring_pre_tax_amount` that is equal to or more
      #
      #   @param recurring_pre_tax_amount_lte [Integer] Get the subscriptions with a `recurring_pre_tax_amount` that is equal to or less
      #
      #   @param sort_by [Symbol, Dodopayments::Models::SubscriptionListParams::SortBy] The field that sets the order of the list. The default is `created_at`.
      #
      #   @param sort_order [Symbol, Dodopayments::Models::SubscriptionListParams::SortOrder] The direction of the sort. The default is `desc`.
      #
      #   @param status [Symbol, Dodopayments::Models::SubscriptionListParams::Status] Filter by status
      #
      #   @param statuses [Array<Symbol, Dodopayments::Models::SubscriptionStatus>] Filter by more than one status. Each subscription in the list has one of these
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

      # Unit of a duration count (e.g. license-key validity period).
      module PaymentFrequencyInterval
        extend Dodopayments::Internal::Type::Enum

        DAY = :Day
        WEEK = :Week
        MONTH = :Month
        YEAR = :Year

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # The field that sets the order of the list. The default is `created_at`. `amount`
      # compares `recurring_pre_tax_amount`, and it needs a `currency` filter.
      # Subscriptions with the same value are in `created_at` order, then in
      # `subscription_id` order. These orders also follow `sort_order`.
      module SortBy
        extend Dodopayments::Internal::Type::Enum

        CREATED_AT = :created_at
        NEXT_BILLING_DATE = :next_billing_date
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

        PENDING = :pending
        ACTIVE = :active
        ON_HOLD = :on_hold
        PAUSED = :paused
        CANCELLED = :cancelled
        FAILED = :failed
        EXPIRED = :expired
        PAST_DUE = :past_due

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end

# frozen_string_literal: true

module Dodopayments
  module Models
    # @see Dodopayments::Resources::Customers#list
    class CustomerListParams < Dodopayments::Internal::Type::BaseModel
      extend Dodopayments::Internal::Type::RequestParameters::Converter
      include Dodopayments::Internal::Type::RequestParameters

      # @!attribute billing_country
      #   Filter by billing country. Each customer in the list has a minimum of one
      #   payment with one of these countries.
      #
      #   @return [Array<Symbol, Dodopayments::Models::CustomerListParams::BillingCountry>, nil]
      optional :billing_country,
               -> { Dodopayments::Internal::Type::ArrayOf[enum: Dodopayments::CustomerListParams::BillingCountry] }

      # @!attribute created_at_gte
      #   Filter customers created on or after this timestamp
      #
      #   @return [Time, nil]
      optional :created_at_gte, Time

      # @!attribute created_at_lte
      #   Filter customers created on or before this timestamp
      #
      #   @return [Time, nil]
      optional :created_at_lte, Time

      # @!attribute email
      #   Filter by customer email
      #
      #   @return [String, nil]
      optional :email, String

      # @!attribute has_active_subscription
      #   With `true`, the list has only the customers with a minimum of one subscription
      #   that gives access: status `active` or `past_due`. With `false`, the list has
      #   only the customers with no such subscription.
      #
      #   @return [Boolean, nil]
      optional :has_active_subscription, Dodopayments::Internal::Type::Boolean

      # @!attribute has_succeeded_payment
      #   With `true`, the list has only the customers with a minimum of one succeeded
      #   payment. With `false`, the list has only the customers with no succeeded
      #   payment.
      #
      #   @return [Boolean, nil]
      optional :has_succeeded_payment, Dodopayments::Internal::Type::Boolean

      # @!attribute name
      #   Filter by customer name (partial match, case-insensitive)
      #
      #   @return [String, nil]
      optional :name, String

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

      # @!attribute q
      #   Find the customers that contain this text in the customer id, the name or the
      #   email. The text has 3 to 100 characters.
      #
      #   @return [String, nil]
      optional :q, String

      # @!attribute sort_by
      #   The field that sets the order of the list. The default is `created_at`.
      #   Customers with the same value are in `created_at` order, then in `customer_id`
      #   order. These orders also follow `sort_order`.
      #
      #   @return [Symbol, Dodopayments::Models::CustomerListParams::SortBy, nil]
      optional :sort_by, enum: -> { Dodopayments::CustomerListParams::SortBy }

      # @!attribute sort_order
      #   The direction of the sort. The default is `desc`.
      #
      #   @return [Symbol, Dodopayments::Models::CustomerListParams::SortOrder, nil]
      optional :sort_order, enum: -> { Dodopayments::CustomerListParams::SortOrder }

      # @!method initialize(billing_country: nil, created_at_gte: nil, created_at_lte: nil, email: nil, has_active_subscription: nil, has_succeeded_payment: nil, name: nil, page_number: nil, page_size: nil, q: nil, sort_by: nil, sort_order: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Dodopayments::Models::CustomerListParams} for more details.
      #
      #   @param billing_country [Array<Symbol, Dodopayments::Models::CustomerListParams::BillingCountry>] Filter by billing country. Each customer in the list has a minimum of one paymen
      #
      #   @param created_at_gte [Time] Filter customers created on or after this timestamp
      #
      #   @param created_at_lte [Time] Filter customers created on or before this timestamp
      #
      #   @param email [String] Filter by customer email
      #
      #   @param has_active_subscription [Boolean] With `true`, the list has only the customers with a minimum of one subscription
      #
      #   @param has_succeeded_payment [Boolean] With `true`, the list has only the customers with a minimum of one succeeded pay
      #
      #   @param name [String] Filter by customer name (partial match, case-insensitive)
      #
      #   @param page_number [Integer] Page number default is 0
      #
      #   @param page_size [Integer] Page size default is 10 max is 100
      #
      #   @param q [String] Find the customers that contain this text in the customer id, the name or the em
      #
      #   @param sort_by [Symbol, Dodopayments::Models::CustomerListParams::SortBy] The field that sets the order of the list. The default is `created_at`. Customer
      #
      #   @param sort_order [Symbol, Dodopayments::Models::CustomerListParams::SortOrder] The direction of the sort. The default is `desc`.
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

      # The field that sets the order of the list. The default is `created_at`.
      # Customers with the same value are in `created_at` order, then in `customer_id`
      # order. These orders also follow `sort_order`.
      module SortBy
        extend Dodopayments::Internal::Type::Enum

        CREATED_AT = :created_at
        NAME = :name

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
    end
  end
end

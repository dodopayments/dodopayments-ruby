# frozen_string_literal: true

module Dodopayments
  [Dodopayments::Internal::Type::BaseModel, *Dodopayments::Internal::Type::BaseModel.subclasses].each do |cls|
    cls.define_sorbet_constant!(:OrHash) { T.type_alias { T.any(cls, Dodopayments::Internal::AnyHash) } }
  end

  Dodopayments::Internal::Util.walk_namespaces(Dodopayments::Models).each do |mod|
    case mod
    in Dodopayments::Internal::Type::Enum | Dodopayments::Internal::Type::Union
      mod.constants.each do |name|
        case mod.const_get(name)
        in true | false
          mod.define_sorbet_constant!(:TaggedBoolean) { T.type_alias { T::Boolean } }
          mod.define_sorbet_constant!(:OrBoolean) { T.type_alias { T::Boolean } }
        in Integer
          mod.define_sorbet_constant!(:TaggedInteger) { T.type_alias { Integer } }
          mod.define_sorbet_constant!(:OrInteger) { T.type_alias { Integer } }
        in Float
          mod.define_sorbet_constant!(:TaggedFloat) { T.type_alias { Float } }
          mod.define_sorbet_constant!(:OrFloat) { T.type_alias { Float } }
        in Symbol
          mod.define_sorbet_constant!(:TaggedSymbol) { T.type_alias { Symbol } }
          mod.define_sorbet_constant!(:OrSymbol) { T.type_alias { T.any(Symbol, String) } }
        else
        end
      end
    else
    end
  end

  Dodopayments::Internal::Util.walk_namespaces(Dodopayments::Models)
                              .lazy
                              .grep(Dodopayments::Internal::Type::Union)
                              .each do |mod|
    const = :Variants
    next if mod.sorbet_constant_defined?(const)

    mod.define_sorbet_constant!(const) { T.type_alias { mod.to_sorbet_type } }
  end

  AbandonedCheckoutDetectedWebhookEvent = Dodopayments::Models::AbandonedCheckoutDetectedWebhookEvent

  AbandonedCheckoutRecoveredWebhookEvent = Dodopayments::Models::AbandonedCheckoutRecoveredWebhookEvent

  AcceptedPolicy = Dodopayments::Models::AcceptedPolicy

  AddMeterToPrice = Dodopayments::Models::AddMeterToPrice

  AddonCartResponseItem = Dodopayments::Models::AddonCartResponseItem

  AddonCreateParams = Dodopayments::Models::AddonCreateParams

  AddonDeleteParams = Dodopayments::Models::AddonDeleteParams

  AddonListParams = Dodopayments::Models::AddonListParams

  AddonPriceTier = Dodopayments::Models::AddonPriceTier

  AddonPricingModel = Dodopayments::Models::AddonPricingModel

  AddonResponse = Dodopayments::Models::AddonResponse

  AddonRetrieveParams = Dodopayments::Models::AddonRetrieveParams

  Addons = Dodopayments::Models::Addons

  AddonTrialBilling = Dodopayments::Models::AddonTrialBilling

  AddonUnarchiveParams = Dodopayments::Models::AddonUnarchiveParams

  AddonUpdateImagesParams = Dodopayments::Models::AddonUpdateImagesParams

  AddonUpdateParams = Dodopayments::Models::AddonUpdateParams

  AppInstallationRetrieveSettingsParams = Dodopayments::Models::AppInstallationRetrieveSettingsParams

  AppliedDiscount = Dodopayments::Models::AppliedDiscount

  AttachAddon = Dodopayments::Models::AttachAddon

  AttachCreditEntitlement = Dodopayments::Models::AttachCreditEntitlement

  AttachExistingCustomer = Dodopayments::Models::AttachExistingCustomer

  AttachProductEntitlement = Dodopayments::Models::AttachProductEntitlement

  AuditEntry = Dodopayments::Models::AuditEntry

  AuditLogListParams = Dodopayments::Models::AuditLogListParams

  AuditLogRetrieveParams = Dodopayments::Models::AuditLogRetrieveParams

  AutoTopUpRequest = Dodopayments::Models::AutoTopUpRequest

  AutoTopUpResponse = Dodopayments::Models::AutoTopUpResponse

  BalanceLedgerEntry = Dodopayments::Models::BalanceLedgerEntry

  BalanceRetrieveLedgerParams = Dodopayments::Models::BalanceRetrieveLedgerParams

  BillingAddress = Dodopayments::Models::BillingAddress

  Blocklist = Dodopayments::Models::Blocklist

  Brand = Dodopayments::Models::Brand

  BrandArchiveParams = Dodopayments::Models::BrandArchiveParams

  BrandCreateParams = Dodopayments::Models::BrandCreateParams

  BrandListParams = Dodopayments::Models::BrandListParams

  BrandRetrieveParams = Dodopayments::Models::BrandRetrieveParams

  Brands = Dodopayments::Models::Brands

  BrandUpdateImagesParams = Dodopayments::Models::BrandUpdateImagesParams

  BrandUpdateParams = Dodopayments::Models::BrandUpdateParams

  CancellationFeedback = Dodopayments::Models::CancellationFeedback

  CbbOverageBehavior = Dodopayments::Models::CbbOverageBehavior

  CbbProrationBehavior = Dodopayments::Models::CbbProrationBehavior

  ChargeType = Dodopayments::Models::ChargeType

  CheckoutAddon = Dodopayments::Models::CheckoutAddon

  CheckoutSessionBillingAddress = Dodopayments::Models::CheckoutSessionBillingAddress

  CheckoutSessionBlockedWebhookEvent = Dodopayments::Models::CheckoutSessionBlockedWebhookEvent

  CheckoutSessionCreatedWebhookEvent = Dodopayments::Models::CheckoutSessionCreatedWebhookEvent

  CheckoutSessionCreateParams = Dodopayments::Models::CheckoutSessionCreateParams

  CheckoutSessionCustomization = Dodopayments::Models::CheckoutSessionCustomization

  CheckoutSessionExpiredWebhookEvent = Dodopayments::Models::CheckoutSessionExpiredWebhookEvent

  CheckoutSessionExpireParams = Dodopayments::Models::CheckoutSessionExpireParams

  CheckoutSessionFlags = Dodopayments::Models::CheckoutSessionFlags

  CheckoutSessionPreviewParams = Dodopayments::Models::CheckoutSessionPreviewParams

  CheckoutSessionRequest = Dodopayments::Models::CheckoutSessionRequest

  CheckoutSessionResponse = Dodopayments::Models::CheckoutSessionResponse

  CheckoutSessionRetrieveParams = Dodopayments::Models::CheckoutSessionRetrieveParams

  CheckoutSessionStatus = Dodopayments::Models::CheckoutSessionStatus

  CheckoutSessionUpdatedWebhookEvent = Dodopayments::Models::CheckoutSessionUpdatedWebhookEvent

  CollectionMethod = Dodopayments::Models::CollectionMethod

  Conjunction = Dodopayments::Models::Conjunction

  CountryCode = Dodopayments::Models::CountryCode

  CreateNewCustomer = Dodopayments::Models::CreateNewCustomer

  CredentialKind = Dodopayments::Models::CredentialKind

  CreditAddedWebhookEvent = Dodopayments::Models::CreditAddedWebhookEvent

  CreditAutoTopUpFailedWebhookEvent = Dodopayments::Models::CreditAutoTopUpFailedWebhookEvent

  CreditAutoTopUpSucceededWebhookEvent = Dodopayments::Models::CreditAutoTopUpSucceededWebhookEvent

  CreditBalanceLowWebhookEvent = Dodopayments::Models::CreditBalanceLowWebhookEvent

  CreditDeductedWebhookEvent = Dodopayments::Models::CreditDeductedWebhookEvent

  CreditEntitlement = Dodopayments::Models::CreditEntitlement

  CreditEntitlementCartResponse = Dodopayments::Models::CreditEntitlementCartResponse

  CreditEntitlementCreateParams = Dodopayments::Models::CreditEntitlementCreateParams

  CreditEntitlementDeleteParams = Dodopayments::Models::CreditEntitlementDeleteParams

  CreditEntitlementListParams = Dodopayments::Models::CreditEntitlementListParams

  CreditEntitlementMappingResponse = Dodopayments::Models::CreditEntitlementMappingResponse

  CreditEntitlementRetrieveParams = Dodopayments::Models::CreditEntitlementRetrieveParams

  CreditEntitlements = Dodopayments::Models::CreditEntitlements

  CreditEntitlementUndeleteParams = Dodopayments::Models::CreditEntitlementUndeleteParams

  CreditEntitlementUpdateParams = Dodopayments::Models::CreditEntitlementUpdateParams

  CreditExpiredWebhookEvent = Dodopayments::Models::CreditExpiredWebhookEvent

  CreditManualAdjustmentWebhookEvent = Dodopayments::Models::CreditManualAdjustmentWebhookEvent

  CreditOverageChargedWebhookEvent = Dodopayments::Models::CreditOverageChargedWebhookEvent

  CreditOverageResetWebhookEvent = Dodopayments::Models::CreditOverageResetWebhookEvent

  CreditRolledOverWebhookEvent = Dodopayments::Models::CreditRolledOverWebhookEvent

  CreditRolloverForfeitedWebhookEvent = Dodopayments::Models::CreditRolloverForfeitedWebhookEvent

  Currency = Dodopayments::Models::Currency

  Customer = Dodopayments::Models::Customer

  CustomerCreatedWebhookEvent = Dodopayments::Models::CustomerCreatedWebhookEvent

  CustomerCreateParams = Dodopayments::Models::CustomerCreateParams

  CustomerDeletePaymentMethodParams = Dodopayments::Models::CustomerDeletePaymentMethodParams

  CustomerLimitedDetails = Dodopayments::Models::CustomerLimitedDetails

  CustomerListCreditEntitlementsParams = Dodopayments::Models::CustomerListCreditEntitlementsParams

  CustomerListEntitlementGrantsParams = Dodopayments::Models::CustomerListEntitlementGrantsParams

  CustomerListEntitlementsParams = Dodopayments::Models::CustomerListEntitlementsParams

  CustomerListParams = Dodopayments::Models::CustomerListParams

  CustomerPortalSession = Dodopayments::Models::CustomerPortalSession

  CustomerRequest = Dodopayments::Models::CustomerRequest

  CustomerRetrieveParams = Dodopayments::Models::CustomerRetrieveParams

  CustomerRetrievePaymentMethodsParams = Dodopayments::Models::CustomerRetrievePaymentMethodsParams

  Customers = Dodopayments::Models::Customers

  CustomerUpdatedWebhookEvent = Dodopayments::Models::CustomerUpdatedWebhookEvent

  CustomerUpdateParams = Dodopayments::Models::CustomerUpdateParams

  CustomField = Dodopayments::Models::CustomField

  CustomFieldResponse = Dodopayments::Models::CustomFieldResponse

  DigitalProductDelivery = Dodopayments::Models::DigitalProductDelivery

  DigitalProductDeliveryFile = Dodopayments::Models::DigitalProductDeliveryFile

  Discount = Dodopayments::Models::Discount

  DiscountCoverage = Dodopayments::Models::DiscountCoverage

  DiscountCreatedWebhookEvent = Dodopayments::Models::DiscountCreatedWebhookEvent

  DiscountCreateParams = Dodopayments::Models::DiscountCreateParams

  DiscountDeletedWebhookEvent = Dodopayments::Models::DiscountDeletedWebhookEvent

  DiscountDeleteParams = Dodopayments::Models::DiscountDeleteParams

  DiscountDetail = Dodopayments::Models::DiscountDetail

  DiscountListParams = Dodopayments::Models::DiscountListParams

  DiscountRetrieveByCodeParams = Dodopayments::Models::DiscountRetrieveByCodeParams

  DiscountRetrieveParams = Dodopayments::Models::DiscountRetrieveParams

  DiscountRetrieveReservationsParams = Dodopayments::Models::DiscountRetrieveReservationsParams

  DiscountType = Dodopayments::Models::DiscountType

  DiscountUpdatedWebhookEvent = Dodopayments::Models::DiscountUpdatedWebhookEvent

  DiscountUpdateParams = Dodopayments::Models::DiscountUpdateParams

  Dispute = Dodopayments::Models::Dispute

  DisputeAcceptedWebhookEvent = Dodopayments::Models::DisputeAcceptedWebhookEvent

  DisputeAcceptParams = Dodopayments::Models::DisputeAcceptParams

  DisputeCancelledWebhookEvent = Dodopayments::Models::DisputeCancelledWebhookEvent

  DisputeChallengedWebhookEvent = Dodopayments::Models::DisputeChallengedWebhookEvent

  DisputeChallengeParams = Dodopayments::Models::DisputeChallengeParams

  DisputeExpiredWebhookEvent = Dodopayments::Models::DisputeExpiredWebhookEvent

  DisputeListParams = Dodopayments::Models::DisputeListParams

  DisputeLostWebhookEvent = Dodopayments::Models::DisputeLostWebhookEvent

  DisputeOpenedWebhookEvent = Dodopayments::Models::DisputeOpenedWebhookEvent

  DisputeRetrieveParams = Dodopayments::Models::DisputeRetrieveParams

  Disputes = Dodopayments::Models::Disputes

  DisputeStage = Dodopayments::Models::DisputeStage

  DisputeStatus = Dodopayments::Models::DisputeStatus

  DisputeWonWebhookEvent = Dodopayments::Models::DisputeWonWebhookEvent

  DunningRecoveredWebhookEvent = Dodopayments::Models::DunningRecoveredWebhookEvent

  DunningStartedWebhookEvent = Dodopayments::Models::DunningStartedWebhookEvent

  DunningState = Dodopayments::Models::DunningState

  Entitlement = Dodopayments::Models::Entitlement

  EntitlementCreateParams = Dodopayments::Models::EntitlementCreateParams

  EntitlementDeleteParams = Dodopayments::Models::EntitlementDeleteParams

  EntitlementGrantCreatedWebhookEvent = Dodopayments::Models::EntitlementGrantCreatedWebhookEvent

  EntitlementGrantDeliveredWebhookEvent = Dodopayments::Models::EntitlementGrantDeliveredWebhookEvent

  EntitlementGrantFailedWebhookEvent = Dodopayments::Models::EntitlementGrantFailedWebhookEvent

  EntitlementGrantRevokedWebhookEvent = Dodopayments::Models::EntitlementGrantRevokedWebhookEvent

  EntitlementIntegrationType = Dodopayments::Models::EntitlementIntegrationType

  EntitlementListParams = Dodopayments::Models::EntitlementListParams

  EntitlementRetrieveParams = Dodopayments::Models::EntitlementRetrieveParams

  Entitlements = Dodopayments::Models::Entitlements

  EntitlementUpdateParams = Dodopayments::Models::EntitlementUpdateParams

  Event = Dodopayments::Models::Event

  EventInput = Dodopayments::Models::EventInput

  Feature = Dodopayments::Models::Feature

  FeatureType = Dodopayments::Models::FeatureType

  FeeAmount = Dodopayments::Models::FeeAmount

  FilterOperator = Dodopayments::Models::FilterOperator

  FilterType = Dodopayments::Models::FilterType

  FuturePayment = Dodopayments::Models::FuturePayment

  GetDispute = Dodopayments::Models::GetDispute

  GitHubPermission = Dodopayments::Models::GitHubPermission

  IntegrationConfig = Dodopayments::Models::IntegrationConfig

  IntegrationConfigResponse = Dodopayments::Models::IntegrationConfigResponse

  IntentStatus = Dodopayments::Models::IntentStatus

  Invoice = Dodopayments::Models::Invoice

  InvoiceAddNoteParams = Dodopayments::Models::InvoiceAddNoteParams

  InvoiceCreateHostedLinkParams = Dodopayments::Models::InvoiceCreateHostedLinkParams

  InvoiceCreateParams = Dodopayments::Models::InvoiceCreateParams

  InvoiceDeleteParams = Dodopayments::Models::InvoiceDeleteParams

  InvoiceDuplicateParams = Dodopayments::Models::InvoiceDuplicateParams

  InvoiceEvent = Dodopayments::Models::InvoiceEvent

  InvoiceFinalizedWebhookEvent = Dodopayments::Models::InvoiceFinalizedWebhookEvent

  InvoiceFinalizeParams = Dodopayments::Models::InvoiceFinalizeParams

  InvoiceLine = Dodopayments::Models::InvoiceLine

  InvoiceListEventsParams = Dodopayments::Models::InvoiceListEventsParams

  InvoiceListParams = Dodopayments::Models::InvoiceListParams

  InvoiceMarkedUncollectableWebhookEvent = Dodopayments::Models::InvoiceMarkedUncollectableWebhookEvent

  InvoiceMarkUncollectableParams = Dodopayments::Models::InvoiceMarkUncollectableParams

  InvoicePaidWebhookEvent = Dodopayments::Models::InvoicePaidWebhookEvent

  InvoicePastDueWebhookEvent = Dodopayments::Models::InvoicePastDueWebhookEvent

  InvoicePaymentFailedWebhookEvent = Dodopayments::Models::InvoicePaymentFailedWebhookEvent

  InvoicePreviewExistingParams = Dodopayments::Models::InvoicePreviewExistingParams

  InvoicePreviewParams = Dodopayments::Models::InvoicePreviewParams

  InvoiceReopenedWebhookEvent = Dodopayments::Models::InvoiceReopenedWebhookEvent

  InvoiceRetrieveParams = Dodopayments::Models::InvoiceRetrieveParams

  InvoiceRetryParams = Dodopayments::Models::InvoiceRetryParams

  Invoices = Dodopayments::Models::Invoices

  InvoiceSendParams = Dodopayments::Models::InvoiceSendParams

  InvoiceSentWebhookEvent = Dodopayments::Models::InvoiceSentWebhookEvent

  InvoiceStatus = Dodopayments::Models::InvoiceStatus

  InvoiceUpdateDunningParams = Dodopayments::Models::InvoiceUpdateDunningParams

  InvoiceUpdateParams = Dodopayments::Models::InvoiceUpdateParams

  InvoiceVoidedWebhookEvent = Dodopayments::Models::InvoiceVoidedWebhookEvent

  InvoiceVoidParams = Dodopayments::Models::InvoiceVoidParams

  LicenseActivateParams = Dodopayments::Models::LicenseActivateParams

  LicenseDeactivateParams = Dodopayments::Models::LicenseDeactivateParams

  LicenseKey = Dodopayments::Models::LicenseKey

  LicenseKeyCreatedWebhookEvent = Dodopayments::Models::LicenseKeyCreatedWebhookEvent

  LicenseKeyCreateParams = Dodopayments::Models::LicenseKeyCreateParams

  LicenseKeyDuration = Dodopayments::Models::LicenseKeyDuration

  LicenseKeyInstance = Dodopayments::Models::LicenseKeyInstance

  LicenseKeyInstanceListParams = Dodopayments::Models::LicenseKeyInstanceListParams

  LicenseKeyInstanceRetrieveParams = Dodopayments::Models::LicenseKeyInstanceRetrieveParams

  LicenseKeyInstanceUpdateParams = Dodopayments::Models::LicenseKeyInstanceUpdateParams

  LicenseKeyListParams = Dodopayments::Models::LicenseKeyListParams

  LicenseKeyRetrieveParams = Dodopayments::Models::LicenseKeyRetrieveParams

  LicenseKeyStatus = Dodopayments::Models::LicenseKeyStatus

  LicenseKeyUpdateParams = Dodopayments::Models::LicenseKeyUpdateParams

  LicenseValidateParams = Dodopayments::Models::LicenseValidateParams

  Locale = Dodopayments::Models::Locale

  LocaleInfo = Dodopayments::Models::LocaleInfo

  ManualRetry = Dodopayments::Models::ManualRetry

  ManualRetryState = Dodopayments::Models::ManualRetryState

  MeCredential = Dodopayments::Models::MeCredential

  MeResponse = Dodopayments::Models::MeResponse

  MeRetrieveParams = Dodopayments::Models::MeRetrieveParams

  # @type [Dodopayments::Internal::Type::Converter]
  Metadata = Dodopayments::Models::Metadata

  MetadataItem = Dodopayments::Models::MetadataItem

  Meter = Dodopayments::Models::Meter

  MeterAggregation = Dodopayments::Models::MeterAggregation

  MeterArchiveParams = Dodopayments::Models::MeterArchiveParams

  MeterCartResponseItem = Dodopayments::Models::MeterCartResponseItem

  MeterCreateParams = Dodopayments::Models::MeterCreateParams

  MeterCreditEntitlementCartResponse = Dodopayments::Models::MeterCreditEntitlementCartResponse

  MeterFilter = Dodopayments::Models::MeterFilter

  MeterListParams = Dodopayments::Models::MeterListParams

  MeterRetrieveParams = Dodopayments::Models::MeterRetrieveParams

  Meters = Dodopayments::Models::Meters

  MeterUnarchiveParams = Dodopayments::Models::MeterUnarchiveParams

  MeterUpdateParams = Dodopayments::Models::MeterUpdateParams

  MiscListLocalesParams = Dodopayments::Models::MiscListLocalesParams

  MiscListSupportedCountriesParams = Dodopayments::Models::MiscListSupportedCountriesParams

  ModerationCategory = Dodopayments::Models::ModerationCategory

  ModerationCategoryProvenance = Dodopayments::Models::ModerationCategoryProvenance

  ModerationCategoryScores = Dodopayments::Models::ModerationCategoryScores

  ModerationDecision = Dodopayments::Models::ModerationDecision

  ModerationProvenance = Dodopayments::Models::ModerationProvenance

  ModerationRetrieveUsageParams = Dodopayments::Models::ModerationRetrieveUsageParams

  ModerationScreenParams = Dodopayments::Models::ModerationScreenParams

  NewCustomer = Dodopayments::Models::NewCustomer

  OnDemandSubscription = Dodopayments::Models::OnDemandSubscription

  OneTimeProductCartItem = Dodopayments::Models::OneTimeProductCartItem

  Payment = Dodopayments::Models::Payment

  PaymentCancelledWebhookEvent = Dodopayments::Models::PaymentCancelledWebhookEvent

  PaymentCancelParams = Dodopayments::Models::PaymentCancelParams

  PaymentCreateParams = Dodopayments::Models::PaymentCreateParams

  PaymentFailedWebhookEvent = Dodopayments::Models::PaymentFailedWebhookEvent

  PaymentListParams = Dodopayments::Models::PaymentListParams

  PaymentMethodTypes = Dodopayments::Models::PaymentMethodTypes

  PaymentProcessingWebhookEvent = Dodopayments::Models::PaymentProcessingWebhookEvent

  PaymentRefundStatus = Dodopayments::Models::PaymentRefundStatus

  PaymentRetrieveLineItemsParams = Dodopayments::Models::PaymentRetrieveLineItemsParams

  PaymentRetrieveParams = Dodopayments::Models::PaymentRetrieveParams

  PaymentRetrieveRetryStateParams = Dodopayments::Models::PaymentRetrieveRetryStateParams

  PaymentRetryParams = Dodopayments::Models::PaymentRetryParams

  PaymentSucceededWebhookEvent = Dodopayments::Models::PaymentSucceededWebhookEvent

  PayoutCreatedWebhookEvent = Dodopayments::Models::PayoutCreatedWebhookEvent

  PayoutFailedWebhookEvent = Dodopayments::Models::PayoutFailedWebhookEvent

  PayoutInProgressWebhookEvent = Dodopayments::Models::PayoutInProgressWebhookEvent

  PayoutListParams = Dodopayments::Models::PayoutListParams

  PayoutOnHoldWebhookEvent = Dodopayments::Models::PayoutOnHoldWebhookEvent

  Payouts = Dodopayments::Models::Payouts

  PayoutSuccessWebhookEvent = Dodopayments::Models::PayoutSuccessWebhookEvent

  Price = Dodopayments::Models::Price

  PriceBreakdown = Dodopayments::Models::PriceBreakdown

  Product = Dodopayments::Models::Product

  ProductArchiveParams = Dodopayments::Models::ProductArchiveParams

  ProductCollection = Dodopayments::Models::ProductCollection

  ProductCollectionCreateParams = Dodopayments::Models::ProductCollectionCreateParams

  ProductCollectionDeleteParams = Dodopayments::Models::ProductCollectionDeleteParams

  ProductCollectionListParams = Dodopayments::Models::ProductCollectionListParams

  ProductCollectionRetrieveParams = Dodopayments::Models::ProductCollectionRetrieveParams

  ProductCollections = Dodopayments::Models::ProductCollections

  ProductCollectionUnarchiveParams = Dodopayments::Models::ProductCollectionUnarchiveParams

  ProductCollectionUpdateImagesParams = Dodopayments::Models::ProductCollectionUpdateImagesParams

  ProductCollectionUpdateParams = Dodopayments::Models::ProductCollectionUpdateParams

  ProductCreatedWebhookEvent = Dodopayments::Models::ProductCreatedWebhookEvent

  ProductCreateParams = Dodopayments::Models::ProductCreateParams

  ProductEntitlementSummary = Dodopayments::Models::ProductEntitlementSummary

  ProductItemReq = Dodopayments::Models::ProductItemReq

  ProductListParams = Dodopayments::Models::ProductListParams

  ProductRetrieveParams = Dodopayments::Models::ProductRetrieveParams

  Products = Dodopayments::Models::Products

  ProductUnarchiveParams = Dodopayments::Models::ProductUnarchiveParams

  ProductUpdatedWebhookEvent = Dodopayments::Models::ProductUpdatedWebhookEvent

  ProductUpdateFilesParams = Dodopayments::Models::ProductUpdateFilesParams

  ProductUpdateParams = Dodopayments::Models::ProductUpdateParams

  Refund = Dodopayments::Models::Refund

  RefundCreateParams = Dodopayments::Models::RefundCreateParams

  RefundFailedWebhookEvent = Dodopayments::Models::RefundFailedWebhookEvent

  RefundListItem = Dodopayments::Models::RefundListItem

  RefundListParams = Dodopayments::Models::RefundListParams

  RefundNetworkReferenceType = Dodopayments::Models::RefundNetworkReferenceType

  RefundRetrieveParams = Dodopayments::Models::RefundRetrieveParams

  RefundStatus = Dodopayments::Models::RefundStatus

  RefundSucceededWebhookEvent = Dodopayments::Models::RefundSucceededWebhookEvent

  ScheduledPlanChange = Dodopayments::Models::ScheduledPlanChange

  SecurityHistoryListParams = Dodopayments::Models::SecurityHistoryListParams

  Subscription = Dodopayments::Models::Subscription

  SubscriptionActiveWebhookEvent = Dodopayments::Models::SubscriptionActiveWebhookEvent

  SubscriptionCancelChangePlanParams = Dodopayments::Models::SubscriptionCancelChangePlanParams

  SubscriptionCancelledBy = Dodopayments::Models::SubscriptionCancelledBy

  SubscriptionCancelledWebhookEvent = Dodopayments::Models::SubscriptionCancelledWebhookEvent

  SubscriptionChangePlanParams = Dodopayments::Models::SubscriptionChangePlanParams

  SubscriptionChargeParams = Dodopayments::Models::SubscriptionChargeParams

  SubscriptionCreateParams = Dodopayments::Models::SubscriptionCreateParams

  SubscriptionData = Dodopayments::Models::SubscriptionData

  SubscriptionExpiredWebhookEvent = Dodopayments::Models::SubscriptionExpiredWebhookEvent

  SubscriptionFailedWebhookEvent = Dodopayments::Models::SubscriptionFailedWebhookEvent

  SubscriptionListParams = Dodopayments::Models::SubscriptionListParams

  SubscriptionOnHoldWebhookEvent = Dodopayments::Models::SubscriptionOnHoldWebhookEvent

  SubscriptionPastDueWebhookEvent = Dodopayments::Models::SubscriptionPastDueWebhookEvent

  SubscriptionPausedWebhookEvent = Dodopayments::Models::SubscriptionPausedWebhookEvent

  SubscriptionPaymentMethodInactiveWebhookEvent =
    Dodopayments::Models::SubscriptionPaymentMethodInactiveWebhookEvent

  SubscriptionPlanChangedWebhookEvent = Dodopayments::Models::SubscriptionPlanChangedWebhookEvent

  SubscriptionPreviewChangePlanParams = Dodopayments::Models::SubscriptionPreviewChangePlanParams

  SubscriptionReactivatedWebhookEvent = Dodopayments::Models::SubscriptionReactivatedWebhookEvent

  SubscriptionRenewedWebhookEvent = Dodopayments::Models::SubscriptionRenewedWebhookEvent

  SubscriptionRetrieveCreditUsageParams = Dodopayments::Models::SubscriptionRetrieveCreditUsageParams

  SubscriptionRetrieveParams = Dodopayments::Models::SubscriptionRetrieveParams

  SubscriptionRetrieveUpcomingInvoiceParams =
    Dodopayments::Models::SubscriptionRetrieveUpcomingInvoiceParams

  SubscriptionRetrieveUsageHistoryParams = Dodopayments::Models::SubscriptionRetrieveUsageHistoryParams

  SubscriptionServicePeriod = Dodopayments::Models::SubscriptionServicePeriod

  SubscriptionStartTrialParams = Dodopayments::Models::SubscriptionStartTrialParams

  SubscriptionStatus = Dodopayments::Models::SubscriptionStatus

  SubscriptionUnpausedWebhookEvent = Dodopayments::Models::SubscriptionUnpausedWebhookEvent

  SubscriptionUpcomingResumeWebhookEvent = Dodopayments::Models::SubscriptionUpcomingResumeWebhookEvent

  SubscriptionUpdatedWebhookEvent = Dodopayments::Models::SubscriptionUpdatedWebhookEvent

  SubscriptionUpdateParams = Dodopayments::Models::SubscriptionUpdateParams

  SubscriptionUpdatePaymentMethodParams = Dodopayments::Models::SubscriptionUpdatePaymentMethodParams

  SubscriptionUpdatePaymentMethodWebhookEvent =
    Dodopayments::Models::SubscriptionUpdatePaymentMethodWebhookEvent

  TaxCategory = Dodopayments::Models::TaxCategory

  ThemeConfig = Dodopayments::Models::ThemeConfig

  ThemeModeConfig = Dodopayments::Models::ThemeModeConfig

  ThreeDSFlow = Dodopayments::Models::ThreeDSFlow

  ThreeDSStatus = Dodopayments::Models::ThreeDSStatus

  TimeInterval = Dodopayments::Models::TimeInterval

  Translation = Dodopayments::Models::Translation

  TranslationsListResponse = Dodopayments::Models::TranslationsListResponse

  UnsafeUnwrapWebhookEvent = Dodopayments::Models::UnsafeUnwrapWebhookEvent

  UnwrapWebhookEvent = Dodopayments::Models::UnwrapWebhookEvent

  UpdateSubscriptionPlanReq = Dodopayments::Models::UpdateSubscriptionPlanReq

  UpsellDraftOffer = Dodopayments::Models::UpsellDraftOffer

  UpsellFunnel = Dodopayments::Models::UpsellFunnel

  UpsellFunnelArchiveParams = Dodopayments::Models::UpsellFunnelArchiveParams

  UpsellFunnelCreateParams = Dodopayments::Models::UpsellFunnelCreateParams

  UpsellFunnelDraft = Dodopayments::Models::UpsellFunnelDraft

  UpsellFunnelListItem = Dodopayments::Models::UpsellFunnelListItem

  UpsellFunnelListParams = Dodopayments::Models::UpsellFunnelListParams

  UpsellFunnelPublishParams = Dodopayments::Models::UpsellFunnelPublishParams

  UpsellFunnelRestoreParams = Dodopayments::Models::UpsellFunnelRestoreParams

  UpsellFunnelRetrieveParams = Dodopayments::Models::UpsellFunnelRetrieveParams

  UpsellFunnelRetrieveProductOptionsParams = Dodopayments::Models::UpsellFunnelRetrieveProductOptionsParams

  UpsellFunnelRetrieveReportParams = Dodopayments::Models::UpsellFunnelRetrieveReportParams

  UpsellFunnelStatus = Dodopayments::Models::UpsellFunnelStatus

  UpsellFunnelTrigger = Dodopayments::Models::UpsellFunnelTrigger

  UpsellFunnelUnpublishParams = Dodopayments::Models::UpsellFunnelUnpublishParams

  UpsellFunnelUpdateDraftParams = Dodopayments::Models::UpsellFunnelUpdateDraftParams

  UpsellFunnelUpdateParams = Dodopayments::Models::UpsellFunnelUpdateParams

  UpsellFunnelVersion = Dodopayments::Models::UpsellFunnelVersion

  UpsellJourney = Dodopayments::Models::UpsellJourney

  UpsellJourneyRetrieveParams = Dodopayments::Models::UpsellJourneyRetrieveParams

  UpsellJourneyStatus = Dodopayments::Models::UpsellJourneyStatus

  UpsellJourneyStep = Dodopayments::Models::UpsellJourneyStep

  UpsellLiveCollection = Dodopayments::Models::UpsellLiveCollection

  UpsellLiveProduct = Dodopayments::Models::UpsellLiveProduct

  UpsellOffer = Dodopayments::Models::UpsellOffer

  UpsellOfferAddon = Dodopayments::Models::UpsellOfferAddon

  UpsellOfferCondition = Dodopayments::Models::UpsellOfferCondition

  UpsellOfferKind = Dodopayments::Models::UpsellOfferKind

  UpsellPayMode = Dodopayments::Models::UpsellPayMode

  UpsellProductOptions = Dodopayments::Models::UpsellProductOptions

  UpsellReport = Dodopayments::Models::UpsellReport

  UpsellReportEdge = Dodopayments::Models::UpsellReportEdge

  UpsellReportOffer = Dodopayments::Models::UpsellReportOffer

  UpsellReportRevenue = Dodopayments::Models::UpsellReportRevenue

  UpsellStepOutcome = Dodopayments::Models::UpsellStepOutcome

  UpsellTriggerScope = Dodopayments::Models::UpsellTriggerScope

  UpsellTriggerSummary = Dodopayments::Models::UpsellTriggerSummary

  UpsellUpgradeProduct = Dodopayments::Models::UpsellUpgradeProduct

  UsageEventIngestParams = Dodopayments::Models::UsageEventIngestParams

  UsageEventListParams = Dodopayments::Models::UsageEventListParams

  UsageEventRetrieveParams = Dodopayments::Models::UsageEventRetrieveParams

  UsageThresholdFailureAction = Dodopayments::Models::UsageThresholdFailureAction

  WebhookCreateParams = Dodopayments::Models::WebhookCreateParams

  WebhookDeleteParams = Dodopayments::Models::WebhookDeleteParams

  WebhookDetails = Dodopayments::Models::WebhookDetails

  WebhookEventType = Dodopayments::Models::WebhookEventType

  WebhookListParams = Dodopayments::Models::WebhookListParams

  WebhookPayload = Dodopayments::Models::WebhookPayload

  WebhookRetrieveParams = Dodopayments::Models::WebhookRetrieveParams

  WebhookRetrieveSecretParams = Dodopayments::Models::WebhookRetrieveSecretParams

  Webhooks = Dodopayments::Models::Webhooks

  WebhookUnsafeUnwrapParams = Dodopayments::Models::WebhookUnsafeUnwrapParams

  WebhookUnwrapParams = Dodopayments::Models::WebhookUnwrapParams

  WebhookUpdateParams = Dodopayments::Models::WebhookUpdateParams
end

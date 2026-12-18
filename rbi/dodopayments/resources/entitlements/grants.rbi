# typed: strong

module Dodopayments
  module Resources
    class Entitlements
      class Grants
        # POST /entitlements/{id}/grants (public API). Gives a digital files or feature
        # flag entitlement to a customer with no payment, for example to a customer that
        # you imported.
        sig do
          params(
            id: String,
            customer_id: String,
            subscription_id: T.nilable(String),
            request_options: Dodopayments::RequestOptions::OrHash
          ).returns(Dodopayments::Entitlements::EntitlementGrant)
        end
        def create(
          # Entitlement ID
          id,
          # The customer that gets the entitlement.
          customer_id:,
          # A subscription of the customer whose current product has the entitlement. The
          # grant then follows the subscription: Dodo revokes it on hold and restores it on
          # resume. Omit it for a grant that stays until you revoke it.
          subscription_id: nil,
          request_options: {}
        )
        end

        # PATCH /entitlements/{id}/grants/{grant_id} (public API). Only a license key
        # grant that has a key accepts it.
        sig do
          params(
            grant_id: String,
            id: String,
            license_key:
              T.nilable(
                Dodopayments::Entitlements::GrantUpdateParams::LicenseKey::OrHash
              ),
            subscription_id: T.nilable(String),
            request_options: Dodopayments::RequestOptions::OrHash
          ).returns(Dodopayments::Entitlements::EntitlementGrant)
        end
        def update(
          # Path param: Grant ID
          grant_id,
          # Path param: Entitlement ID
          id:,
          # Body param: The fields of the license key of the grant.
          license_key: nil,
          # Body param: Links the grant and its license key to a subscription of the same
          # customer. The subscription then turns the key off and on, and Dodo makes no
          # second key for it. You cannot send `null`.
          subscription_id: nil,
          request_options: {}
        )
        end

        # GET /entitlements/{id}/grants (public API)
        sig do
          params(
            id: String,
            customer_id: String,
            external_license_id: String,
            page_number: Integer,
            page_size: Integer,
            status:
              Dodopayments::Entitlements::GrantListParams::Status::OrSymbol,
            request_options: Dodopayments::RequestOptions::OrHash
          ).returns(
            Dodopayments::Internal::DefaultPageNumberPagination[
              Dodopayments::Entitlements::EntitlementGrant
            ]
          )
        end
        def list(
          # Entitlement ID
          id,
          # Filter by customer ID
          customer_id: nil,
          # Filter by the ID of the license key on the platform that you used before Dodo
          external_license_id: nil,
          # Page number (default 0)
          page_number: nil,
          # Page size (default 10, max 100)
          page_size: nil,
          # Filter by grant status
          status: nil,
          request_options: {}
        )
        end

        # For entitlements whose license-key config uses `manual` fulfillment, grants are
        # created in the `pending` state without a key. Call this endpoint to deliver the
        # key: the grant moves to `delivered`, the customer is emailed the key, and the
        # `license_key.created` and `entitlement_grant.delivered` webhook events are sent.
        sig do
          params(
            grant_id: String,
            key: String,
            activations_limit: T.nilable(Integer),
            expires_at: T.nilable(Time),
            request_options: Dodopayments::RequestOptions::OrHash
          ).returns(Dodopayments::Entitlements::EntitlementGrant)
        end
        def fulfill_license_key(
          # Grant ID
          grant_id,
          # The license key value to deliver to the customer.
          key:,
          # Per-key activation limit. Defaults to the entitlement's license-key
          # configuration.
          activations_limit: nil,
          # When the key expires. Defaults to the duration in the entitlement's license-key
          # configuration.
          expires_at: nil,
          request_options: {}
        )
        end

        # GET /entitlements/grants (public API)
        sig do
          params(
            external_license_id: String,
            page_number: Integer,
            page_size: Integer,
            request_options: Dodopayments::RequestOptions::OrHash
          ).returns(
            Dodopayments::Internal::DefaultPageNumberPagination[
              Dodopayments::Entitlements::EntitlementGrant
            ]
          )
        end
        def list_all(
          # Filter by the ID of the license key on the platform that you used before Dodo.
          # The ID is unique in your business, thus the list has zero or one grant.
          external_license_id: nil,
          # Page number (default 0)
          page_number: nil,
          # Page size (default 10, max 100)
          page_size: nil,
          request_options: {}
        )
        end

        # Revoke a single grant. Idempotent: re-revoking an already-revoked grant returns
        # the grant in its current state.
        sig do
          params(
            grant_id: String,
            id: String,
            request_options: Dodopayments::RequestOptions::OrHash
          ).returns(Dodopayments::Entitlements::EntitlementGrant)
        end
        def revoke(
          # Grant ID
          grant_id,
          # Entitlement ID
          id:,
          request_options: {}
        )
        end

        # @api private
        sig { params(client: Dodopayments::Client).returns(T.attached_class) }
        def self.new(client:)
        end
      end
    end
  end
end

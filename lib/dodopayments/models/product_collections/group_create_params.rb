# frozen_string_literal: true

module Dodopayments
  module Models
    module ProductCollections
      # @see Dodopayments::Resources::ProductCollections::Groups#create
      class GroupCreateParams < Dodopayments::Models::ProductCollections::ProductCollectionGroupDetails
        extend Dodopayments::Internal::Type::RequestParameters::Converter
        include Dodopayments::Internal::Type::RequestParameters

        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!method initialize(products:, id:, group_name: nil, status: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Dodopayments::Models::ProductCollections::GroupCreateParams} for more details.
        #
        #   @param products [Array<Dodopayments::Models::ProductCollections::GroupProduct>] Products in this group
        #
        #   @param id [String]
        #
        #   @param group_name [String, nil] Optional group name. Multiple groups can have null names, but named groups must
        #
        #   @param status [Boolean, nil] Status of the group (defaults to true if not provided)
        #
        #   @param request_options [Dodopayments::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end

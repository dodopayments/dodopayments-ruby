# frozen_string_literal: true

module Dodopayments
  module Models
    module Blocklist
      module Customers
        class BlockedCustomerNoteRequest < Dodopayments::Internal::Type::BaseModel
          # @!attribute note
          #   The text of the note
          #
          #   @return [String]
          required :note, String

          # @!method initialize(note:)
          #   @param note [String] The text of the note
        end
      end
    end
  end
end

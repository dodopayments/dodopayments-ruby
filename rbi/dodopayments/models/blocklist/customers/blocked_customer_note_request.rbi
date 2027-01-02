# typed: strong

module Dodopayments
  module Models
    module Blocklist
      module Customers
        class BlockedCustomerNoteRequest < Dodopayments::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Dodopayments::Blocklist::Customers::BlockedCustomerNoteRequest,
                Dodopayments::Internal::AnyHash
              )
            end

          # The text of the note
          sig { returns(String) }
          attr_accessor :note

          sig { params(note: String).returns(T.attached_class) }
          def self.new(
            # The text of the note
            note:
          )
          end

          sig { override.returns({ note: String }) }
          def to_hash
          end
        end
      end
    end
  end
end

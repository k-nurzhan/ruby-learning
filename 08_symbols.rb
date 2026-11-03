# frozen_string_literal: true

a = :status
b = :status
p a.equal?(b)
s1 = String.new('status') # because frozen_string_literal: true transfroms 2 objects with the same string to one object
s2 = String.new('status')
p s1.equal?(s2)
p s1 == s2
p :status == 'status'
# rubocop:disable Lint/SymbolConversion
p :status.to_s # to String
p 'status'.to_sym # to Symbol
# rubocop:enable Lint/SymbolConversion

h = { status: 'paid' }
p h[:status]
p h['status']
p h[:status] == 'paid'
p h[:status].equal?(:paid)
# rubocop:disable Lint/SymbolConversion
p 'paid'.to_sym.equal?(:paid)
# rubocop:enable Lint/SymbolConversion

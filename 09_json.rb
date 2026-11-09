# frozen_string_literal: true

require 'json'

raw = '{"status": "paid", "qty": 3}'
a = JSON.parse(raw)
b = JSON.parse(raw, symbolize_names: true)

p b[:status] == :paid
p b[:qty].class
p a[:status]
# p a.fetch(:status) # KeyError: key not found: :status

params = { 'page' => '2', 'per_page' => '10' }
q = params.transform_keys(&:to_sym)

p params[:page]
p q[:page]
p Integer(q[:page]) + 1

# p "abc".to_i # result 0
# p Integer("abc") # ArgumentError: invalid value for Integer(): "abc"

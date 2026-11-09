# frozen_string_literal: true

require 'json'

raw = '{"status": "paid", "qty": 3}'
a = JSON.parse(raw)
b = JSON.parse(raw, symbolize_names: true)

p b[:status] == :paid
p b[:qty].class
p a.fetch(:status)

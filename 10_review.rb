# frozen_string_literal: true

require 'json'

data = JSON.parse('{"role":"admoin", "qty":3}')
sym = data.transform_keys(&:to_sym)
n = 'abc'.to_i

p data[:role]
p sym[:qty].class
p n
puts 'ok' if n
p Integer('abc')

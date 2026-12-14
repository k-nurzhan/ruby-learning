# frozen_string_literal: true

require 'json'

stock = { 'apple' => 0, 'pear' => 5 }
r = stock.each { |name, qty| puts name if qty.positive? }
p r
p(stock.map { |name, _qty| name.upcase })
p(stock.transform_values { |qty| qty + 10 })
p(stock.to_h { |name, qty| [qty, name] })
p stock

data = JSON.parse('{"order": {"items": [{"sku": "B7", "qty": 3}]}}')

p data.dig('order', 'items', 0, 'qty')
p data.dig('order', 'items', 1, 'qty')
p data.dig(:order, 'items')

def size_label(num)
  case num
  when 0 then 'empty'
  when 1, 2 then 'few'
  end
end

p size_label(2)
p size_label(0)
p size_label(5)

def grade(score)
  case score
  when 90..100 then 'A'
  when 60..89 then 'B'
  when Integer then 'C'
  else 'invalid'
  end
end

p grade(95)
p grade(10)
p grade('95')

user_data = JSON.parse('{"order": {"user":{"name": "Ann"}}}')

p user_data.fetch('order').fetch('user').fetch('id')

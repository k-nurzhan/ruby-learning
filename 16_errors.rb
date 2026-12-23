# frozen_string_literal: true

def average(total, count)
  total / count
rescue ZeroDivisionError => e
  puts "bad_input: #{e.message}"
  nil
end

p average(10, 2)
p average(10, 0)

def page_from(params)
  Integer(params.fetch('page'))
rescue KeyError => e
  puts "no_key: #{e.message}"
  1
rescue ArgumentError => e
  puts "no_page_num #{e.message}"
  nil
end

p page_from({ 'page' => '2' })
p page_from({})
p page_from({ 'page' => 'a' })

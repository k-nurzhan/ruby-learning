# frozen_string_literal: true

def average(total, count)
  total / count
rescue ZeroDivisionError => e
  puts "bad_input: #{e.message}"
  nil
end

p average(10, 2)
p average(10, 0)

class PageError < StandardError
end

def page_from(params)
  num = Integer(params.fetch('page'))
  raise PageError, "page numbers must be positive #{num}" if num < 1

  num
rescue KeyError, ArgumentError => e
  raise PageError, e.message
  # rescue KeyError => e #old version
  # puts "no_key: #{e.message}"
  # 1
  # rescue ArgumentError => e
  # puts "no_page_num #{e.message}"
  # nil
end

def show_page(params)
  "page #{page_from(params)}"
rescue PageError => e
  puts "show_page failed: #{e.message}"
  nil
end

p page_from({ 'page' => '2' })
p page_from({})
p page_from({ 'page' => 'a' })
p show_page({ 'page' => '3' })
p show_page({ 'page' => '-5' })
p show_page({ 'page' => '0' })
p show_page({ 'page' => 'a' })
p show_page({})

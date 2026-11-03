# frozen_string_literal: true

def first_negative(numbers)
  numbers.find(&:negative?)
end

p first_negative([3, -1, -5])
p first_negative([1, 2])

nums = [1, 2, 3]

p nums.select(&:even?)
p nums.reject(&:odd?)

puts 'has negative' if nums.select(&:negative?)
puts 'found negative' if nums.find(&:negative?)

p [2, 3, 4].reduce(1) { |acc, n| acc * n }
p [].reduce(0) { |acc, n| acc + n }
p([].reduce { |acc, n| acc + n })

def evens(numbers)
  numbers.select(&:even?)
end

puts 'found' if evens([1, 3])
p evens([1, 3])
p evens([1, 4, 6])

p %w[x yy].reduce([]) { |acc, w| acc << w.size }

# rubocop:disable Style/EachWithObject, Style/ReduceToHash
result = %w[a b].reduce({}) do |h, w|
  h[w] = 1
  h
end
# rubocop:enable Style/EachWithObject, Style/ReduceToHash

p result

p %w[a b].each_with_object({}) { |w, h| h[w] = 1 } # rubocop:disable Style/ReduceToHash

nums = [4, -7, 2]

p(nums.sort_by(&:abs)) # equal to { |n| n.abs }
p(nums.max_by(&:-@)) # equal to { |n| -n }
p [].reduce(10) { |acc, n| acc + n }

nums = [5, 8]

r = nums.each_with_index { |n, i| n * i }
p r
p(nums.map.with_index { |n, i| n * i })
p(nums.select.with_index { |_n, i| i.zero? })

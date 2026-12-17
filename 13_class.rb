# frozen_string_literal: true

# Cup with a fixed size, example of instance variables
class Cup
  def initialize(size)
    @size = size
    # 'done' trap from Claude, new returns the object; the last value of initialize is discarded
  end

  # rubocop:disable-next Style/TrivialAccessors
  def size
    @size
  end
end

c = Cup.new(300)
p c.size
p c.class
p Cup.new(100).size
p c.size

# rubocop:disable-next Style/OneClassPerFile  --Ruby requires one class per file, this file is learning file with multiple classes
# Mug with a fixed color, example of instance variables, without disabling rubocop
class Mug
  attr_reader :color

  def initialize(color)
    @color = color
  end
end

p Mug.new('red').color

# rubocop:disable-next Style/OneClassPerFile
# Box: attr_accessor allows writing from outside, attr_reader is read-only
class Box
  attr_accessor :label
  attr_reader :weight

  def initialize(label, weight)
    @label = label
    @weight = weight
  end
end

b = Box.new('books', 10)
b.label = 'toys'
p b.label
p b.weight
# b.weight = 20  # => NoMethodError: undefined method 'weight=' (attr_reader only)

# rubocop:disable-next Style/OneClassPerFile
# Tank: calling a writer inside a method requires self, without it - creates a local variable
class Tank
  attr_accessor :level

  def initialize
    @level = 0
  end

  def fill
    # rubocop:disable-next Style/RedundantAssignment
    level = 100
    level
  end

  def refill
    self.level = 100
  end
end

t = Tank.new
p t.fill
p t.level
p t.refill
p t.level

# rubocop:disable-next Style/OneClassPerFile
# Price: example of def self.x - gives a new method to the Price
class Price
  attr_reader :cents

  def initialize(cents)
    @cents = cents
  end

  def self.zero
    new(0)
  end

  def double
    Price.new(cents * 2)
  end
end

a = Price.zero
p a.cents
b = Price.new(150).double
p b.cents
p b.class
# p a.zero # => NoMethodError: undefined method 'zero' for an instance of Price

# rubocop:disable-next Style/OneClassPerFile
# Account: example of inheritance
class Account
  attr_reader :balance

  def initialize(balance)
    @balance = balance
  end

  def fee
    10
  end

  def summary
    "#{balance} - #{fee}"
  end
end

# rubocop:disable-next Style/OneClassPerFile
# Premium: super calls parents method
class Premium < Account
  def fee
    super - 5
  end
end

p Premium.new(100).summary
p Account.new(100).summary
p Premium.new(50).fee

# rubocop:disable-next Style/OneClassPerFile
# User: private methods can't be called from outside the object, but works when called inside of other methods
class User
  def initialize(name, password)
    @name = name
    @password = password
  end

  def greet
    "Hi, #{@name}#{masked}"
  end

  private

  def masked
    " (#{'*' * @password.size})"
  end
end

u = User.new('Ali', 'abc')
p u.greet
p u.respond_to?(:masked)
p u.masked

# frozen_string_literal: true

# Describable: example of include modules - module it's a method without objects, gives one method to different objects
module Describable
  def describe
    "#{self.class}: #{title}"
  end
end

# rubocop:disable-next Style/OneClassPerFile
# Book: has title
class Book
  include Describable

  attr_reader :title

  def initialize(title)
    @title = title
  end
end

# rubocop:disable-next Style/OneClassPerFile
# Film: also has title
class Film
  include Describable

  attr_reader :title

  def initialize(title)
    @title = title
  end
end

p Book.new('Dune').describe
p Film.new('Alien').describe
p Book.ancestors.first(3)

# rubocop:disable-next Style/OneClassPerFile
# Priced: modules example
module Priced
  def label
    "#{name} - #{price} KZT"
  end

  def price
    100
  end
end

# rubocop:disable-next Style/OneClassPerFile
# Tea: includes priced, has name
class Tea
  include Priced

  def name
    'tea'
  end
end

# rubocop:disable-next Style/OneClassPerFile
# Cake: includes priced, has name, price
class Cake
  include Priced

  def name
    'cake'
  end

  def price
    500
  end
end

# rubocop:disable-next Style/OneClassPerFile
# Box: includes Priced
class Box
  include Priced
end

p Tea.new.label
p Cake.new.label
p Cake.ancestors.first(2)
p Box.new.label

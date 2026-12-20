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
# p Box.new.label 'Priced#label': undefined local variable or method 'name' for an instance of Box (NameError)

# rubocop:disable-next Style/OneClassPerFile
# Finder: module extend gives method to objects who called method
module Finder
  def find_by_name(name)
    "#{self} found #{name}"
  end
end

# rubocop:disable-next Style/OneClassPerFile
# User: class to show extend
class User
  extend Finder
end

p User.find_by_name('ann')
p User.ancestors.include?(Finder)
# p User.new.find_by_name('ann') undefined method 'find_by_name' for an instance of User (NoMethodError)

# rubocop:disable-next Style/OneClassPerFile
# Stamp: practical example of extend
module Stamp
  def stamp
    "[#{self}]"
  end
end

# rubocop:disable-next Style/OneClassPerFile
# Example class with include
class Note
  include Stamp

  def to_s
    'note'
  end
end

# rubocop:disable-next Style/OneClassPerFile
# Folder: example class
class Folder
  extend Stamp
end

p Note.new.stamp
p Folder.stamp
p Folder.ancestors.include?(Stamp)
p Note.ancestors.include?(Stamp)
# p Note.stamp undefined method 'stamp' for class Note (NoMethodError)

# rubocop:disable-next Style/OneClassPerFile
# Basket: example of enumerable
class Basket
  include Enumerable

  def initialize(*items)
    @items = items
  end

  def each(&)
    @items.each(&)
  end
end

b = Basket.new(3, 8, 5)
p(b.map { |n| n * 2 })
p b.select(&:even?)
p b.sort
p b.include?(5)
p Basket.ancestors.first(2)

# rubocop:disable-next Style/OneClassPerFile
# Shelf: example of Enumerable
class Shelf
  include Enumerable

  def initialize(*books)
    @books = books
  end

  def each
    @books.each { |b| yield b.upcase }
  end

  def count
    'many'
  end
end

# rubocop:disable-next Style/OneClassPerFile
# Crate: example of Enumerable
class Crate
  include Enumerable
end

s = Shelf.new('ruby', 'go', 'sql')
p s.map(&:size)
p s.min_by(&:size)
p s.count
p s.to_a
p s.first
# p Crate.new.map { |x| x } 'Enumerable#map': undefined method 'each' for an instance of Crate (NoMethodError

# rubocop:disable-next Style/OneClassPerFile
# Size: example of Comparable
class Size
  include Comparable

  attr_reader :cem

  def initialize(cem)
    @cem = cem
  end

  def <=>(other)
    cem <=> other.cem
  end
end

s = Size.new(30)
m = Size.new(50)
p 3 <=> 5
p s < m
p s == Size.new(30)
p m.between?(s, Size.new(60))
p [m, s].max.cem

# rubocop:disable-next Style/OneClassPerFile
# Task: example of Comparable
class Task
  include Comparable

  attr_reader :title, :priority

  def initialize(title, priority)
    @title = title
    @priority = priority
  end

  def <=>(other)
    other.priority <=> priority
  end
end

# rubocop:disable-next Style/OneClassPerFile
# Plain: example of Comparable
class Plain
  def initialize(num)
    @num = num
  end
end

a = Task.new('mail', 1)
b = Task.new('deploy', 3)
c = Task.new('call', 1)
x = Plain.new(1)
y = Plain.new(1)

p a > b
p a == c
p [a, b, c].min.title
p x == y
p x < y

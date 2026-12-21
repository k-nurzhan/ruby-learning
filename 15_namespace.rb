# frozen_string_literal: true

# Payments: example of modules with classes inside
module Payments
  # Invoice: example of modules with classes inside
  class Invoice
    def label
      'payment invoice'
    end
  end

  def self.build
    Invoice.new
  end
end

# rubocop:disable-next Style/OneClassPerFile
# Shop: example of modules with classes inside
module Shop
  # Invoice: example of modules with classes inside
  class Invoice
    def label
      'shop invoice'
    end
  end
end

p Payments::Invoice.new.label
p Shop::Invoice.new.label
# p Invoice.new.label  # => NameError: uninitialized constant Invoice.

p Payments.build.label

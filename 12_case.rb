# frozen_string_literal: true

# rubocop:disable-next Style/EmptyCaseCondition
def temp_label(temp)
  case
  when temp.negative? then 'freezing'
  when temp < 15 then 'cold'
  else 'warm'
  end
end

p temp_label(-5)
p temp_label(0)
p temp_label(15)

# rubocop:disable-next Style/EmptyCaseCondition
def bad_label(temp)
  case
  when temp < 15 then 'cold'
  when temp.negative? then 'freezing'
  else 'warm'
  end
end

p bad_label(-5)

def kind(str)
  case str
  when /@/ then 'email'
  when /\d/ then 'has digit'
  else 'text'
  end
end

p kind('a@b.kz')
p kind('room 5')
p kind('a5@b')

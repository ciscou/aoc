INPUT = File.readlines(__FILE__.sub('.rb', '.txt'), chomp: true)

BUTTONS = INPUT.first.split(" ").map do |button|
  case button
  when "[oct]"
    ->(n) { n.to_s(8).to_i }
  when "[bksp]"
    ->(n) { n / 10 }
  when /\[(\d)\]/
    a = $1.to_i
    ->(n) { n * 10 + a }
  when /\[\/(\d)\]/
    a = $1.to_i
    ->(n) { n / a }
  when /\[\*(\d)\]/
    a = $1.to_i
    ->(n) { n * a }
  when /\[(\d)\->(\d)\]/
    a = $1
    b = $2
    ->(n) { n.to_s.tr(a, b).to_i }
  else
    raise "Invalid button #{button.inspect}"
  end
end

def part1(n = 0, depth = 0, seen = Set.new)
  return if depth > 3

  seen.add(n)

  BUTTONS.each do |button|
    part1(button.call(n), depth + 1, seen)
  end

  seen.sum
end

def part2
  sum = 0
  q = [0]
  seen = Set.new

  until q.empty?
    n = q.shift

    next unless n < 10_000
    next unless seen.add?(n)

    sum += n

    BUTTONS.each do |button|
      q << button.call(n)
    end
  end

  sum
end

puts part1
puts part2

INPUT = File.readlines(__FILE__.sub('.rb', '.txt'), chomp: true)

INSTRUCTIONS = INPUT.map do |line|
  case line
  when /\Aacc = acc \+ (-?\d+)( if acc ([<>]) (-?\d+))?\z/
    [:acc_plus_n, $1.to_i, $3, $4.to_i]
  when /\Aacc = (-?\d+) - acc( if acc ([<>]) (-?\d+))?\z/
    [:n_minus_acc, $1.to_i, $3, $4.to_i]
  else
    raise "Invalid line #{line.inspect}"
  end
end

def merge_ranges(ranges)
  ranges = ranges.reject { |r| r.begin > r.end }.sort_by(&:begin)

  ranges.each_with_object([]) do |range, res|
    last = res.last
    if last && range.begin <= last.end + 1   # overlapping or adjacent
      res[-1] = last.begin..[last.end, range.end].max
    else
      res << range
    end
  end
end

ranges = [2026..2026]

INSTRUCTIONS.reverse_each do |instruction|
  op, n, cmp, m = instruction

  prev = ranges.map do |range|
    case op
    when :acc_plus_n
      Range.new(range.begin - n, range.end - n)
    when :n_minus_acc
      Range.new(n - range.end, n - range.begin)
    else
      raise "invalid op #{op.inspect}"
    end
  end

  ranges = merge_ranges(
    case cmp
    when nil
      prev
    when "<"
      prev.map { |r| Range.new(r.begin, [r.end, m - 1].min) } +
        ranges.map { |r| Range.new([r.begin, m].max, r.end) }
    when ">"
      prev.map { |r| Range.new([r.begin, m + 1].max, r.end) } +
        ranges.map { |r| Range.new(r.begin, [r.end, m].min) }
    else
      raise "Invalid cmp #{cmp.inspect}"
    end
  )
end

puts ranges.sum(&:size)

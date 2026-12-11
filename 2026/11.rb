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

def bt(i, goal, seen)
  seen[i+1] ||= Set.new
  return unless seen[i+1].add?(goal)

  return if i < 0

  op, n, cmp, m = INSTRUCTIONS[i]

  prev = case op
  when :acc_plus_n
    goal - n
  when :n_minus_acc
    n - goal
  else
    raise "invalid op #{op.inspect}"
  end

  case cmp
  when nil
    bt(i - 1, prev, seen)
  when "<"
    bt(i - 1, prev, seen) if prev < m
    bt(i - 1, goal, seen) unless goal < m
  when ">"
    bt(i - 1, prev, seen) if prev > m
    bt(i - 1, goal, seen) unless goal > m
  else
    raise "Invalid cmp #{cmp.inspect}"
  end
end

seen = []
bt(INSTRUCTIONS.length - 1, 2026, seen)

puts seen[0].size

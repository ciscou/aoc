INPUT = File.readlines(__FILE__.sub('.rb', '.txt'), chomp: true)

BUTTONS = INPUT.first.split(" ").map do |button|
  case button
  when "[oct]" then [:oct]
  when "[bksp]" then [:div, 10]
  when /\[(\d)\]/ then [:num, $1.to_i]
  when /\[\/(\d)\]/ then [:div, $1.to_i]
  when /\[\*(\d)\]/ then [:mul, $1.to_i]
  when /\[(\d)\->(\d)\]/ then [:replace, $1.to_i, $2.to_i]
  else raise "Invalid button #{button.inspect}"
  end
end

def dfs(n = 0, depth = 0, &block)
  return if depth > 3
  block.call(n)
  BUTTONS.each do |button|
    case button
    in [:oct] then dfs(n.to_s(8).to_i, depth + 1, &block)
    in [:div, a] then dfs(n / a, depth + 1, &block)
    in [:mul, a] then dfs(n * a, depth + 1, &block)
    in [:num, a] then dfs(n * 10 + a, depth + 1, &block)
    in [:replace, a, b] then dfs(n.to_s.tr(a.to_s, b.to_s).to_i, depth + 1, &block)
    else raise "Invalid button #{button.inspect}"
    end
  end
end

def bfs(n = 0, &block)
  q = [n]
  seen = Set.new

  until q.empty?
    n = q.shift

    next unless n < 10_000
    next unless seen.add?(n)
    block.call(n)

    BUTTONS.each do |button|
      case button
      in [:oct] then q << n.to_s(8).to_i
      in [:div, a] then q << n / a
      in [:mul, a] then q << n * a
      in [:num, a] then q << n * 10 + a
      in [:replace, a, b] then q << n.to_s.tr(a.to_s, b.to_s).to_i
      else raise "Invalid button #{button.inspect}"
      end
    end
  end
end

reachable = Set.new
dfs { reachable.add(it) }
puts reachable.sum

reachable = Set.new
bfs { reachable.add(it) }
puts reachable.sum

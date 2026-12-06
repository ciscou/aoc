INPUT = File.readlines(__FILE__.sub('.rb', '.txt'), chomp: true)

adj = Hash.new { |h, k| h[k] = [] }

INPUT.each do |line|
  a, bs = line.split("-")
  bs.split(",").each do |b|
    adj[a] << b
    adj[b] << a
  end
end

def bfs(adj, from, to)
  q = []
  q << [from, [from]]
  seen = Set.new

  until q.empty?
    node, path = q.shift

    next unless seen.add?(node)
    next if path.length > Math.sqrt(adj.size)

    if node == to
      return path
    end

    adj[node].each do |another_node|
      q << [another_node, path + [another_node]]
    end
  end

  nil
end

pp [adj.size, Math.sqrt(adj.size), adj.values.map(&:length).sum]

until adj.size == 1
  corners = adj.select { |k, v| v.length == 2 }.map(&:first)

  sides = corners.combination(2).map do |corner1, corner2|
    bfs(adj, corner1, corner2)
  end.compact

  sides.each do |side|
    side.each do |node|
      adj.delete(node)
      adj.each_key do |k|
        adj[k].delete(node)
      end
    end
  end
end

part1 = adj.keys.first
puts part1

adj = Hash.new { |h, k| h[k] = [] }

INPUT.each do |line|
  a, bs = line.split("-")
  bs.split(",").each do |b|
    adj[a] << b
    adj[b] << a
  end
end
pp [adj.size, Math.sqrt(adj.size), adj.values.map(&:length).sum]

corners = adj.select { |k, v| v.length == 2 }.map(&:first)

grid = {}

sides = corners.combination(2).map do |corner1, corner2|
  bfs(adj, corner1, corner2)
end.compact

side = sides.first
available = adj.keys

DR = 19
DC = 25

side.each_with_index do |cell, row|
  available.delete(cell)
  grid[[41 - row + DR, 41 - 0 + DC]] = cell
end

(1...41).each do |col|
  41.times do |row|
    candidates = available.select { |candidate| adj[candidate].include?(grid[[41-row+DR, 41 - col+1+DC]]) }
    raise "#{candidates.length.inspect}" unless candidates.length == 1
    candidate = candidates.first
    available.delete(candidate)
    grid[[41-row + DR, 41 - col + DC]] = candidate
  end
end

grid.each do |coords, cell|
  pp [coords, cell] if %w[1 2 3 2026].include?(cell)
end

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

pp adj

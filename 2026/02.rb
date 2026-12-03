INPUT = File.readlines(__FILE__.sub('.rb', '.txt'), chomp: true)

WAYPOINTS = "roygbv"

part1 = 0

wi = 0
INPUT.first.each_char do |i|
  loop do
    part1 += 1

    wi += 1
    wi %= WAYPOINTS.length

    break if i == WAYPOINTS[wi]
  end
end

puts part1

AVAILABLE = INPUT.first.chars.tally

FURTHEST = {
  "r" => %w[r v b g y o],
  "o" => %w[o r v b g y],
  "y" => %w[y o r v b g],
  "g" => %w[g y o r v b],
  "b" => %w[b g y o r v],
  "v" => %w[v b g y o r],
}

part2 = 0
wp = "r"
loop do
  candidates = FURTHEST[wp]
  wp = candidates.detect { (AVAILABLE[it] || 0) > 0 }
  break if wp.nil?
  AVAILABLE[wp] -= 1
  part2 += 6 - candidates.index(wp)
end
puts part2

INPUT = File.readlines(__FILE__.sub('.rb', '.txt'), chomp: true)

counts = INPUT.map(&:to_i).tally.sort_by(&:last)
part1 = counts.last(3).map(&:first).reduce(:*)
puts part1

part2 = counts.first(3).map(&:first).reduce(:*)
puts part2

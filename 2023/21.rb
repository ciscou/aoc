INPUT = File.readlines(__FILE__.sub('.rb', '.txt'), chomp: true)

grid = {}
srow, scol = nil, nil

INPUT.each_with_index do |line, row|
  line.chars.each_with_index do |char, col|
    if char == "S"
      srow = row
      scol = col
      char = "."
    end
    grid[[row, col]] = char
  end
end

reachable_in_steps_cache = Hash.new { |h, k| h[k] = Set.new }
reachable_in_steps_cache[0].add([srow, scol])

def calculate_reachable_in_steps(grid, steps, reachable_in_steps_cache)
  return if steps == 0

  calculate_reachable_in_steps(grid, steps - 1, reachable_in_steps_cache)

  reachable_in_steps_cache[steps - 1].each do |pos|
    row, col = pos

    reachable_in_steps_cache[steps].add([row, col-1]) if grid[[row % 131, (col - 1) % 131]] == "."
    reachable_in_steps_cache[steps].add([row, col+1]) if grid[[row % 131, (col + 1) % 131]] == "."
    reachable_in_steps_cache[steps].add([row-1, col]) if grid[[(row - 1) % 131, col % 131]] == "."
    reachable_in_steps_cache[steps].add([row+1, col]) if grid[[(row + 1) % 131, col % 131]] == "."
  end
end

MAX = 4

calculate_reachable_in_steps(grid, 65 + 131 * (MAX - 1), reachable_in_steps_cache)

MAX.times do |i|
  steps = 65 + 131 * i
  puts [steps, reachable_in_steps_cache[steps].size].join(" => ")
end

# https://claude.ai/chat/1cc66106-6091-4803-ab3c-43c490697c6f
def g(n) = 15397 * n**2 + 15495 * n + 3893

part2 = g(26501365)
puts part2

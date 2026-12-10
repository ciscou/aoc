INPUT = File.readlines(__FILE__.sub('.rb', '.txt'), chomp: true)

regions = INPUT.chunk { |line| line.empty? && nil }.map do |_, lines|
  robots = []
  shelters = []
  grid = lines.map.with_index do |line, row|
    line.chars.map.with_index do |char, col|
      case char
      when "@"
        robots << [row, col]
        "."
      when "S"
        shelters << [row, col]
        "."
      else
        char
      end
    end
  end

  { robots:, shelters:, grid: }
end

def solve_robot(region, robot)
  grid = region[:grid]

  q = []
  visited = Set.new
  q << [robot, 0]

  until q.empty?
    pos, steps = q.shift
    row, col = pos
    next unless visited.add?(pos)
    next if grid[row][col] == "#"

    return steps if region[:shelters].include?(pos)

    q << [[row-1, col], steps+1]
    q << [[row+1, col], steps+1]
    q << [[row, col-1], steps+1]
    q << [[row, col+1], steps+1]
  end

  raise "uh oh..."
end

def solve_region(region)
  region[:robots].map { solve_robot(region, it) }.reduce(:+)
end

part1 = regions.map { solve_region(it) }.reduce(:*)
puts part1

def solve_broadcast(region)
  grid = region[:grid]
  robots = region[:robots]

  q = []
  visited = Set.new
  q << [robots, 0]

  until q.empty?
    positions, steps = q.shift
    next unless visited.add?(positions)

    return steps if positions.all? { region[:shelters].include?(it) }

    [
      [-1,  0],
      [ 1,  0],
      [ 0, -1],
      [ 0,  1],
    ].each do |dr, dc|
      next_positions = positions.map do |r, c|
        next [r, c] if grid[r + dr][c + dc] == "#"
        [r+dr, c+dc]
      end
      q << [next_positions, steps + 1]
    end
  end

  raise "uh oh..."
end

part2 = regions.map { solve_broadcast(it) }.reduce(:*)
puts part2

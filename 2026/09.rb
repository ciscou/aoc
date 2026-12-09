# run with RUBY_THREAD_VM_STACK_SIZE=500000000

INPUT = File.readlines(__FILE__.sub('.rb', '.txt'), chomp: true)

grid = INPUT.map(&:chars)
height = grid.length
width = grid.first.length

connexions = height.times.map { width.times.map { {} } }

def deduce(grid, connexions)
  height = grid.length
  width = grid.first.length

  height.times do |row|
    connexions[row][0][:left] = false
    connexions[row][width - 1][:right] = false
  end
  width.times do |col|
    connexions[0][col][:above] = false
    connexions[height - 1][col][:below] = false
  end

  done = false

  until done
    done = true
    grid.each_with_index do |line, row|
      line.each_with_index do |cell, col|
        case cell
        when "#"
          connexions[row-1][col][:below] = false if row > 0
          connexions[row+1][col][:above] = false if row < height - 1
          connexions[row][col-1][:right] = false if col > 0
          connexions[row][col+1][:left] = false if col < width - 1
        when "."
          # no-op
        when "|"
          connexions[row-1][col][:below] = true if row > 0
          connexions[row+1][col][:above] = true if row < height - 1
          connexions[row][col-1][:right] = false if col > 0
          connexions[row][col+1][:left] = false if col < width - 1
        when "-"
          connexions[row-1][col][:below] = false if row > 0
          connexions[row+1][col][:above] = false if row < height - 1
          connexions[row][col-1][:right] = true if col > 0
          connexions[row][col+1][:left] = true if col < width - 1
        when "F"
          connexions[row-1][col][:below] = false if row > 0
          connexions[row+1][col][:above] = true if row < height - 1
          connexions[row][col-1][:right] = false if col > 0
          connexions[row][col+1][:left] = true if col < width - 1
        when "7"
          connexions[row-1][col][:below] = false if row > 0
          connexions[row+1][col][:above] = true if row < height - 1
          connexions[row][col-1][:right] = true if col > 0
          connexions[row][col+1][:left] = false if col < width - 1
        when "L"
          connexions[row-1][col][:below] = true if row > 0
          connexions[row+1][col][:above] = false if row < height - 1
          connexions[row][col-1][:right] = false if col > 0
          connexions[row][col+1][:left] = true if col < width - 1
        when "J"
          connexions[row-1][col][:below] = true if row > 0
          connexions[row+1][col][:above] = false if row < height - 1
          connexions[row][col-1][:right] = true if col > 0
          connexions[row][col+1][:left] = false if col < width - 1
        else
          raise "Invalid cell #{cell.inspect}"
        end
      end
    end

    height.times do |row|
      width.times do |col|
        next unless grid[row][col] == "."

        case connexions[row][col]
        in { above: false, left: false }
          done = false
          grid[row][col] = "F"
        in { above: false, right: false }
          done = false
          grid[row][col] = "7"
        in { below: false, left: false }
          done = false
          grid[row][col] = "L"
        in { below: false, right: false }
          done = false
          grid[row][col] = "J"
        in { left: false, right: false }
          done = false
          grid[row][col] = "|"
        in { above: false, below: false }
          done = false
          grid[row][col] = "-"
        in { left: true, right: true }
          done = false
          grid[row][col] = "-"
        in { above: true, below: true }
          done = false
          grid[row][col] = "|"
        in { left: true, below: true }
          done = false
          grid[row][col] = "7"
        in { left: true, above: true }
          done = false
          grid[row][col] = "J"
        in { right: true, below: true }
          done = false
          grid[row][col] = "F"
        in { right: true, above: true }
          done = false
          grid[row][col] = "L"
        else
          # no-op
        end
      end
    end

  end
end

deduce(grid, connexions)

# puts grid.map(&:join)

part1 = 0

height.times do |row|
  width.times do |col|
    factor = (1 + row + 1000 * col)

    case grid[row][col]
    when "F"
      part1 += 5 * factor
    when "7"
      part1 += 7 * factor
    when "L"
      part1 += 11 * factor
    when "J"
      part1 += 13 * factor
    when "-"
      part1 += 3 * factor
    when "|"
      part1 += 2 * factor
    end
  end
end

puts part1

def single_loop?(grid, connexions)
  height = grid.length
  width = grid.first.length

  row = 0
  col = 0

  visited = 0
  forbidden = :right

  loop do
    visited += 1

    candidates = connexions[row][col].to_a.select(&:last).map(&:first)
    candidates.delete(forbidden)
    return false if candidates.empty?
    return false if candidates.length > 1
    # raise "uh oh... #{forbidden.inspect}, #{candidates.inspect}" if candidates.length > 1

    case candidates.first
    when :left
      col -= 1
      forbidden = :right
    when :right
      col += 1
      forbidden = :left
    when :above
      row -= 1
      forbidden = :below
    when :below
      row += 1
      forbidden = :above
    end

    break if row == 0 && col == 0
  end

  pp visited

  blocks = 0
  grid.each do |line|
    line.each do |cell|
      blocks += 1 if cell == "#"
    end
  end

  visited + blocks == width * height
end

def bt(grid, connexions, row, col)
  height = grid.length
  width = grid.first.length

  unless row < height
    return grid if single_loop?(grid, connexions)
    return nil
  end

  return bt(grid, connexions, row + 1, 0) unless col < width
  return bt(grid, connexions, row, col + 1) unless grid[row][col] == "."

  %w[F J L 7 - |].each do |c|
    case c
    when "F"
      next if connexions[row][col][:below] == false
      next if connexions[row][col][:right] == false
    when "J"
      next if connexions[row][col][:above] == false
      next if connexions[row][col][:left] == false
    when "L"
      next if connexions[row][col][:above] == false
      next if connexions[row][col][:right] == false
    when "7"
      next if connexions[row][col][:below] == false
      next if connexions[row][col][:left] == false
    when "-"
      next if connexions[row][col][:left] == false
      next if connexions[row][col][:right] == false
    when "|"
      next if connexions[row][col][:below] == false
      next if connexions[row][col][:above] == false
    else
      raise "uh oh... #{c.inspect}"
    end

    # TODO: discard impossible candidates
    grid_copy = grid.map { |row| row.map { |cell| cell.dup } }
    connexions_copy = connexions.map { |row| row.map { |cell| cell.dup } }
    grid_copy[row][col] = c
    deduce(grid_copy, connexions_copy)
    g = bt(grid_copy, connexions_copy, row, col + 1)
    return g if g
  end

  nil
end

grid = bt(grid, connexions, 0, 0)

puts grid.map(&:join)

part2 = 0

height.times do |row|
  width.times do |col|
    factor = (1 + row + 1000 * col)

    case grid[row][col]
    when "F"
      part2 += 5 * factor
    when "7"
      part2 += 7 * factor
    when "L"
      part2 += 11 * factor
    when "J"
      part2 += 13 * factor
    when "-"
      part2 += 3 * factor
    when "|"
      part2 += 2 * factor
    end
  end
end

puts part2

# run with RUBY_THREAD_VM_STACK_SIZE=500000000

INPUT = File.readlines(__FILE__.sub('.rb', '.txt'), chomp: true)

grid = INPUT.map(&:chars)
height = grid.length
width = grid.first.length

connexions = height.times.map { width.times.map { {} } }

def deduce(grid, connexions)
  res = []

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

        next_cell = case connexions[row][col]
        in { above: false, left: false }
          "F"
        in { above: false, right: false }
          "7"
        in { below: false, left: false }
          "L"
        in { below: false, right: false }
          "J"
        in { left: false, right: false }
          "|"
        in { above: false, below: false }
          "-"
        in { left: true, right: true }
          "-"
        in { above: true, below: true }
          "|"
        in { left: true, below: true }
          "7"
        in { left: true, above: true }
          "J"
        in { right: true, below: true }
          "F"
        in { right: true, above: true }
          "L"
        else
          nil
        end

        if next_cell
          done = false
          grid[row][col] = next_cell
          res << [row, col]



        end
      end
    end

  end

  grid.each_with_index do |line, row|
    line.each_with_index do |cell, col|
      case cell
      when "#"
        # no-op
      when "."
        # no-op
      when "|"
        return nil if connexions[row][col][:left]
        return nil if connexions[row][col][:right]
        return nil if connexions[row][col][:above] == false
        return nil if connexions[row][col][:below] == false
      when "-"
        return nil if connexions[row][col][:above]
        return nil if connexions[row][col][:below]
        return nil if connexions[row][col][:left] == false
        return nil if connexions[row][col][:right] == false
      when "F"
        return nil if connexions[row][col][:left]
        return nil if connexions[row][col][:above]
        return nil if connexions[row][col][:right] == false
        return nil if connexions[row][col][:below] == false
      when "7"
        return nil if connexions[row][col][:above]
        return nil if connexions[row][col][:right]
        return nil if connexions[row][col][:left] == false
        return nil if connexions[row][col][:below] == false
      when "L"
        return nil if connexions[row][col][:left]
        return nil if connexions[row][col][:below]
        return nil if connexions[row][col][:above] == false
        return nil if connexions[row][col][:right] == false
      when "J"
        return nil if connexions[row][col][:below]
        return nil if connexions[row][col][:right]
        return nil if connexions[row][col][:above] == false
        return nil if connexions[row][col][:left] == false
      else
        raise "Invalid cell #{cell.inspect}"
      end
    end
  end

  res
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

def loop_size(grid, connexions, initial_row, initial_col)
  row = initial_row
  col = initial_col

  visited = 0
  forbidden = nil

  loop do
    visited += 1

    candidates = connexions[row][col].to_a.select(&:last).map(&:first)
    forbidden ||= candidates.first
    candidates.delete(forbidden)
    return nil unless candidates.length == 1
    raise "uh oh... #{forbidden.inspect}, #{candidates.inspect}" unless candidates.length == 1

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

    break if row == initial_row && col == initial_col
  end

  visited
end

blocks = 0
grid.each do |line|
  line.each do |cell|
    blocks += 1 if cell == "#"
  end
end

EXPECTED_LOOP_SIZE = width * height - blocks

$bt_visited = 0
def bt(grid, connexions, row, col)
  $bt_visited += 1
  pp $bt_visited if $bt_visited % 10_000 == 0
  height = grid.length
  width = grid.first.length

  unless row < height
    return grid if loop_size(grid, connexions, 0, 0) == EXPECTED_LOOP_SIZE
    return nil
  end

  return bt(grid, connexions, row + 1, 0) unless col < width
  return bt(grid, connexions, row, col + 1) unless grid[row][col] == "."

  %w[F J L 7 - |].each do |c|
    case c
    when "F"
      next if connexions[row][col][:below] == false
      next if connexions[row][col][:right] == false
      next if connexions[row][col][:left]
      next if connexions[row][col][:above]
    when "J"
      next if connexions[row][col][:above] == false
      next if connexions[row][col][:left] == false
      next if connexions[row][col][:right]
      next if connexions[row][col][:below]
    when "L"
      next if connexions[row][col][:above] == false
      next if connexions[row][col][:right] == false
      next if connexions[row][col][:left]
      next if connexions[row][col][:below]
    when "7"
      next if connexions[row][col][:below] == false
      next if connexions[row][col][:left] == false
      next if connexions[row][col][:right]
      next if connexions[row][col][:above]
    when "-"
      next if connexions[row][col][:left] == false
      next if connexions[row][col][:right] == false
      next if connexions[row][col][:below]
      next if connexions[row][col][:above]
    when "|"
      next if connexions[row][col][:below] == false
      next if connexions[row][col][:above] == false
      next if connexions[row][col][:left]
      next if connexions[row][col][:right]
    else
      raise "uh oh... #{c.inspect}"
    end

    grid_copy = grid.map { |row| row.map { |cell| cell.dup } }
    connexions_copy = connexions.map { |row| row.map { |cell| cell.dup } }
    grid_copy[row][col] = c
    deduced = deduce(grid_copy, connexions_copy)
    next if deduced.nil?
    if (deduced + [[row, col]]).any? { |row, col| ls = loop_size(grid_copy, connexions_copy, row, col) ; ls && ls < EXPECTED_LOOP_SIZE }
      next
    end
    g = bt(grid_copy, connexions_copy, row, col + 1)
    return g if g
  end

  nil
end

grid = bt(grid, connexions, 0, 0)

# puts grid.map(&:join)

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
puts $bt_visited

require_relative "../shared/utils"

INPUT = File.readlines(__FILE__.sub('.rb', '.txt'), chomp: true)

grid = INPUT.map(&:chars)
height = grid.length
width = grid.first.length

connexions = height.times.map { width.times.map { {} } }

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

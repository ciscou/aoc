INPUT = File.readlines(__FILE__.sub('.rb', '.txt'), chomp: true)

part1 = 0

INPUT.length.times do |r1|
  INPUT[r1].length.times do |c1|
    next unless INPUT[r1][c1] == "#"

    ((r1 + 1)...INPUT.length).each do |r2|
      ((c1 + 1)...INPUT[r2].length).each do |c2|
        next unless r2 - r1 == c2 - c1
        part1 += 1 if INPUT[r2][c2] == "#" && INPUT[r1][c2] == "#" && INPUT[r2][c1] == "#"
      end
    end
  end
end

puts part1

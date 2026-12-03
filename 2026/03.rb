INPUT = File.readlines(__FILE__.sub('.rb', '.txt'), chomp: true)

part1 = 0

INPUT.length.times do |r1|
  INPUT[r1].length.times do |c1|
    next unless INPUT[r1][c1] == "#"

    ro = INPUT.length - r1 - 1
    co = INPUT.first.length - c1 - 1

    (1..[ro, co].min).each do |side|
      next unless INPUT[r1 + side][c1 + side] == "#"
      next unless INPUT[r1][c1 + side] == "#"
      next unless INPUT[r1 + side][c1] == "#"

      part1 += 1
    end
  end
end

puts part1

part2 = 0

seen = Set.new

INPUT.length.times do |r1|
  INPUT[r1].length.times do |c1|
    next unless INPUT[r1][c1] == "#"

    # HACK: magic number
    1000.times do |ro|
      r2 = r1 + ro
      break unless r2 < INPUT.length

      # HACK: magic number
      1000.times do |co|
        next if co == 0 && ro == 0

        c2 = c1 + co
        break unless c2 < INPUT[r2].length

        next unless INPUT[r2][c2] == "#"

        r3 = r2 + co
        c3 = c2 - ro

        next if r3 < 0
        next if c3 < 0
        next unless r3 < INPUT.length
        next unless c3 < INPUT[r3].length

        next unless INPUT[r3][c3] == "#"

        r4 = r3 - ro
        c4 = c3 - co

        next if r4 < 0
        next if c4 < 0
        next unless r4 < INPUT.length
        next unless c4 < INPUT[r3].length

        next unless INPUT[r4][c4] == "#"

        if seen.add?([[r1, c1], [r2, c2], [r3, c3], [r4, c4]].sort)
          part2 += 1

          # INPUT.each_with_index do |line, row|
          #   line.chars.each_with_index do |char, col|
          #     if [[r1, c1], [r2, c2], [r3, c3], [r4, c4]].include?([row, col])
          #       print "@"
          #     else
          #       print char
          #     end
          #   end
          #   puts
          # end
          # gets
        end
      end
    end
  end
end

puts part2

INPUT = File.readlines(__FILE__.sub('.rb', '.txt'), chomp: true)

def kk(barcode)
  (1..barcode.length).each do |l|
    instructions = barcode[0, l]

    matches = true

    barcode.chars.each_slice(l) do |slice|
      slice.length.times do |i|
        instructions[i] = slice[i] if instructions[i] == "?"
        matches &= slice[i] == "?" || instructions[i] == slice[i]
      end
    end

    return l if matches
  end
end

part1 = INPUT.sum { kk(it) }
puts part1

part2 = kk(INPUT.join)
puts part2

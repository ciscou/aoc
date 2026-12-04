INPUT = File.readlines(__FILE__.sub('.rb', '.txt'), chomp: true)

part1 = 0

INPUT.each do |barcode|
  (1..barcode.length).each do |l|
    instructions = barcode[0, l]

    matches = true

    barcode.chars.each_slice(l) do |slice|
      slice.length.times do |i|
        instructions[i] = slice[i] if instructions[i] == "?"
        matches &= slice[i] == "?" || instructions[i] == slice[i]
      end
    end

    if matches
      part1 += l
      break
    end
  end
end

puts part1

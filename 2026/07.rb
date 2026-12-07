INPUT = File.readlines(__FILE__.sub('.rb', '.txt'), chomp: true)

POSITIONS = INPUT.each_with_object({}) do |line, h|
  case line
  when /\A(\w+) is at (\d+),(\d+)\z/
    h[$1] = [:at, $1, $2.to_i, $3.to_i]
  when /\A(\w+) is between (\w+) and (\w+)\z/
    h[$1] = [:between, $1, $2, $3]
  when /\A(\w+) is ([+-]\d+),([+-]\d+) from (\w+)\z/
    h[$1] = [:relative, $1, $2.to_i, $3.to_i, $4]
  else
    raise "cannot parse #{line.inspect}"
  end
end

def calculate_position(thing)
  position = POSITIONS[thing]

  case position.first
  when :at
    [position[2], position[3]]
  when :between
    position1 = calculate_position(position[2])
    position2 = calculate_position(position[3])

    [(position1[0] + position2[0]) / 2, (position1[1] + position2[1]) / 2]
  when :relative
    position1 = calculate_position(position[4])

    [position1[0] + position[2], position1[1] + position[3]]
  else
    raise "invalid position #{position.inspect}"
  end
end

part1 = calculate_position("SHOVEL")
puts part1.join(",")

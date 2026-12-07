# ruby 07.rb > 07.mod ; glpsol --math 07.mod

INPUT = File.readlines(__FILE__.sub('.rb', '.txt'), chomp: true)

POSITIONS = INPUT.map do |line|
  case line
  when /\A(\w+) is at (\d+),(\d+)\z/
    [:at, $1, $2.to_i, $3.to_i]
  when /\A(\w+) is between (\w+) and (\w+)\z/
    [:between, $1, $2, $3]
  when /\A(\w+) is ([+-]\d+),([+-]\d+) from (\w+)\z/
    [:relative, $1, $2.to_i, $3.to_i, $4]
  else
    raise "cannot parse #{line.inspect}"
  end
end

thingies = Set.new

POSITIONS.each do |position|
  case position.first
  when :at
    thingies.add(position[1])
  when :between
    thingies.add(position[1])
    thingies.add(position[2])
    thingies.add(position[3])
  when :relative
    thingies.add(position[1])
    thingies.add(position[4])
  else
    raise "invalid position #{position.inspect}"
  end
end

puts %(set L := {#{ thingies.map { "'#{it}'" }.join(", ") }};)
puts %(var x{L};)
puts %(var y{L};)

POSITIONS.each_with_index do |position, i|
  case position.first
  when :at
    puts %(s.t. #{position[1].downcase}_x_#{i}: x['#{position[1]}'] = #{position[2]};)
    puts %(s.t. #{position[1].downcase}_y_#{i}: y['#{position[1]}'] = #{position[3]};)
  when :between
    puts %(s.t. #{position[1].downcase}_x_#{i}: 2*x['#{position[1]}'] = x['#{position[2]}'] + x['#{position[3]}'];)
    puts %(s.t. #{position[1].downcase}_y_#{i}: 2*y['#{position[1]}'] = y['#{position[2]}'] + y['#{position[3]}'];)
  when :relative
    puts %(s.t. #{position[1].downcase}_x_#{i}: x['#{position[1]}'] = #{position[2]} + x['#{position[4]}'];)
    puts %(s.t. #{position[1].downcase}_y_#{i}: y['#{position[1]}'] = #{position[3]} + y['#{position[4]}'];)
  else
    raise "invalid position #{position.inspect}"
  end
end

puts %(solve;)
puts %(display x['SHOVEL'], y['SHOVEL'], x['X'], y['X'];)
puts %(end;)

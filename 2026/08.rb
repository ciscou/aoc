INPUT = File.readlines(__FILE__.sub('.rb', '.txt'), chomp: true)

SEED = INPUT[0].split(": ").last
OFFSET = INPUT[1].split(": ").last.to_i
LENGTH = INPUT[2].split(": ").last.to_i

password = SEED
n = 1
while password.length < OFFSET + LENGTH
  password += password[n-1, n].reverse
  n += 1
end

part1 = password[OFFSET-1, LENGTH]
puts part1

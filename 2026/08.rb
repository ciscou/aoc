INPUT = File.readlines(__FILE__.sub('.rb', '.txt'), chomp: true)

SEED = INPUT[0].split(": ").last
OFFSET = INPUT[1].split(": ").last.to_i
LENGTH = INPUT[2].split(": ").last.to_i

password = SEED.dup
n = 1
while password.length < 30_000_000
  password << password[n-1, n].reverse
  n += 1
end

part1 = password[OFFSET-1, LENGTH]
puts part1

def f(n)
  n * (n - 1) / 2
end

def char_at(password, p)
  return SEED[p] if p < SEED.length
  q = p - SEED.length
  n = (1..10**9).bsearch { |m| f(m) > q } - 1
  j = q - f(n)
  src = 2*n - 2 - j
  password[src]
end

OFFSET_PART_2 = OFFSET + 100000000000000
part2 = LENGTH.times.map do |i|
  char_at(password, OFFSET_PART_2 + i - 1)
end.join
puts part2

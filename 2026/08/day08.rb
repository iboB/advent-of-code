def st(n) = n * (n + 1) / 2
def src(i)
  n = Math.sqrt(2 * i).ceil
  n -= 1 if st(n - 1) >= i
  n + st(n) - i
end

seed, *sl = File.readlines(?i).map { _1.split(?:)[-1].strip }
start, length = sl.map(&:to_i)

puts [start, 100000000000000 + start].map {
  (_1..._1+length).map { |i|
    i = src(i - seed.length) while i > seed.length
    seed[i - 1]
  }.join
}

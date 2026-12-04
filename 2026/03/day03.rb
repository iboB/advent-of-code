size = 0

input = File.readlines(?i).flat_map.with_index { |l, y|
  size = [y, size].max
  l.strip.chars.map.with_index {
    size = [_2, size].max
    _1 == ?# ? _2 + y.i : nil
  }.compact
}.to_set

# a
# for each coord find all axis-aligned squares starting from it
p input.flat_map { |c|
  max = size - [c.real, c.imag].max
  (1..max).select { |q| [q, q.i, q + q.i].all? { input === c + _1 } }
}.size

# b
# brute for each pair find square (finds all squares twice)
p input.to_a.combination(2).count { |a, b|
  diff = b - a
  perp = -1.i * diff
  [b + perp, a + perp].all? { input === _1 }
} / 2

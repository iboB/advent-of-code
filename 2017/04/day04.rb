def a(ps) = ps.count { _1.uniq.size == _1.size }

input = File.readlines(?i).map { _1.strip.split }
p a input
p a(input.map { |p| p.map { _1.chars.sort.join } })

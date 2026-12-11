# passes the example input, but grows way too large for the real input
# off to interval map

eqs = File.readlines(?i).map { |l|
  comp, check = l.strip.split('= ').last.split('if')
  fwd = eval "->(acc) { #{comp} }"
  q = eval ("->(acc) { #{check || 'true'} }")
  split = comp.split
  comp = split[0] + ' - ' + split[2] if split[1] == ?+
  inv = eval "->(acc) { #{comp} }"
  [q, fwd, inv]
}

p eqs.inject(2026) { |acc, (q, fwd, _)| q[acc] ? fwd[acc] : acc }

p eqs.reverse.inject([2026]) { |nums, (q, fwd, inv)|
  nums.map { inv[_1] }.select { q[_1] } + nums.reject { q[_1] }
}.uniq.size

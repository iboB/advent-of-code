J = [?r, ?o, ?y, ?g, ?b, ?v].map.with_index.to_h

def solve(ar) = ([0] + ar).each_cons(2).map {
  diff = _2 - _1
  diff == 0 ? 6 : diff % 6
}.sum

input = File.read(?i).strip.chars.map(&J)

p solve input
p solve input.sort_by { _1 == 0 ? -6 : -_1 }


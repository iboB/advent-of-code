def split_ranges(q, ranges)
  ins = []
  outs = []
  ranges.each { |lo, hi|
    qlo = q === lo
    qhi = q === hi
    if qlo && qhi
      ins << [lo, hi]
    elsif !qlo && !qhi
      outs << [lo, hi]
    elsif qlo
      ins << [lo, q.max]
      outs << [q.max + 1, hi]
    else
      ins << [q.min, hi]
      outs << [lo, q.min - 1]
    end
  }
  [ins, outs]
end

eqs = File.readlines(?i).map { |l|
  comp, check = l.strip.split('= ').last.split('if').map(&:split)
  fwd = eval "->(acc) { #{comp.join(' ')} }"
  comp[1] = '-' if comp[1] == ?+
  inv = eval "->(acc) { #{comp.join(' ')} }"

  q = if !check
    nil..
  elsif check[1] == ?>
    check[2].to_i + 1..
  else
    ..check[2].to_i - 1
  end
  [q, fwd, inv]
}

# a
p eqs.inject(2026) { |acc, (q, fwd, _)| q === acc ? fwd[acc] : acc }

# b
p eqs.reverse.inject([[2026,2026]]) { |ranges, (q, _, inv)|
  ranges =
    split_ranges(q, ranges)[1] + # outside of q before inv
    split_ranges(q, ranges.map { [inv[_1], inv[_2]].sort })[0] # in q after inv

  merged = []
  ranges.sort_by { _1 }.each do |lo, hi|
    if merged.empty? || merged[-1][1] < lo - 1
      merged << [lo, hi]
    else
      merged[-1][1] = [merged[-1][1], hi].max
    end
  end
  merged
}.sum { _2 - _1 + 1 }

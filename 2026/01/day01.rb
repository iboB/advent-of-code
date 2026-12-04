p File.readlines(?i).map(&:to_i).tally.to_a.sort_by(&:last).map(&:first).yield_self{[_1[-3..].inject(:*), _1[..2].inject(:*)]}

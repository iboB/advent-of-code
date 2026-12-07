defs = File.readlines(?i).to_h {
  k, is, *r = _1.strip.split(/ |,/)
  [k, r]
}
p Hash.new { |h, k|
  op, x, y, z = defs[k]
  h[k] = case op
    when 'at' then x.to_i + y.to_i.i
    when 'between' then (h[x] + h[z]) / 2
    else h[z] + op.to_i + x.to_i.i
  end
}['SHOVEL'].rect

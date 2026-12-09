Dirs = [-1+0i, -1i, +1i, 1+0i]

Conn = {
  ?. => Dirs,
  ?| => [-1i, +1i],
  ?- => [-1+0i, 1+0i],
  ?F => [1+0i, 1i],
  ?7 => [-1+0i, 1i],
  ?L => [1+0i, -1i],
  ?J => [-1+0i, -1i],
}.transform_values(&:to_set)

InvConn = Conn.invert

Cost = Conn.keys.zip([0, 2, 3, 5, 7, 11, 13]).to_h

board = File.readlines(?i).flat_map.with_index { |l, y|
  l.strip.chars.map.with_index { |c, x|
    c == ?# ? nil : [x + y.i, c]
  }
}.compact.to_h

# fill
while true
  changed = false
  board.each { |pos, c|
    next if c != ?.
    avail = Dirs.select { Conn[board[pos + _1]] === -_1 }
    super_avail = avail.select { board[pos + _1] != ?. }
    avail = super_avail if super_avail.size == 2
    next if avail.size != 2
    avail = avail.to_set
    board[pos] = InvConn[avail]
    changed = true
  }
  break unless changed
end

# cost
p board.sum { |pos, c|
  Cost[c] * (1 + pos.real * 1000 + pos.imag)
}

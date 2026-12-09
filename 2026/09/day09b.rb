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

def fill_certain(board, edges)
  while true
    changed = false
    board.each_key { |pos|
      es = Dirs.map { pos + pos + _1 }
      on = es.count { edges[_1] }
      unk = es.select { edges[_1].nil? }

      raise "bad" if on > 2 || on + unk.size < 2

      next if unk.empty?
      val = if on == 2
        false
      elsif on + unk.size == 2
        true
      else
        next
      end
      unk.each { edges[_1] = val }
      changed = true
    }

    seen = Set[]
    board.each_key { |start|
      next if seen === start
      path_ends = []
      path_len = 0
      stack = [start]
      while stack.any?
        e = stack.pop
        next if seen === e
        seen << e
        path_len += 1
        ns = Dirs.select { edges[e + e + _1] }.map { e + _1 }
        path_ends << e if ns.size < 2
        ns.each { stack << _1 }
      end

      if path_ends.empty?
        # closed loop
        return path_len == board.size
      end

      next if path_ends.size == 1

      a, b = path_ends

      if (a-b).abs == 1
        # neighbors => an edge here will close the path prematurely
        edges[a+b] = false
        changed = true
      end
    }
    raise "incomplete" unless changed
  end
end

board = File.readlines(?i).flat_map.with_index { |l, y|
  l.strip.chars.map.with_index { |c, x|
    c == ?# ? nil : [x + y.i, c]
  }
}.compact.to_h

edges = {}
board.each { |pos, c|
  Dirs.each {
    ek = pos + pos + _1
    if !board[pos + _1]
      edges[ek] = false
    elsif c != ?.
      edges[pos + pos + _1] = Conn[c] === _1
    end
  }
}

fill_certain(board, edges)

# edge-based cost
p board.keys.sum { |pos|
  ns = Dirs.select { edges[pos + pos + _1] }
  next 0 if ns.size != 2
  Cost[InvConn[ns.to_set]] * (1 + pos.real * 1000 + pos.imag)
}

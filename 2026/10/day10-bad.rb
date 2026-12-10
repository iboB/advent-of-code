Dirs = [-1+0i, -1i, +1i, 1+0i]

def shelter_dist(map)
  dist = map.select { _2 == ?S }.keys.to_h { [_1, 0] }
  bfs = dist.keys
  while bfs.any?
    cur = bfs.shift
    Dirs.each { |dir|
      nxt = cur + dir
      next if !map[nxt] || dist[nxt]
      dist[nxt] = dist[cur] + 1
      bfs << nxt
    }
  end
  dist
end

def pathfind(map, starts, sd)
  seen = {starts => 0}
  bfs = [starts]
  limitlen = sd.values_at(*starts).sum
  while bfs.any?
    curs = bfs.shift

    Dirs.each { |dir|
      nxts = curs.map { |cur|
        nxt = cur + dir
        map[nxt] ? nxt : cur
      }

      next if seen[nxts]
      len = seen[nxts] = seen[curs] + 1
      newlimit = len + sd.values_at(*nxts).sum
      if newlimit < limitlen
        limitlen = newlimit
        #p limitlen
      end
      next if len > limitlen
      return len if nxts.all? { map[_1] == ?S }

      bfs << nxts
    }
  end
end

def solve_b(map, sd)
  starts = map.select { _2 == ?@ }.keys
  pathfind(map, starts, sd)
end

maps = File.read(?i).split("\n\n").map { |m|
  m.lines.flat_map.with_index { |l, y|
    l.strip.chars.map.with_index { |c, x|
      c == ?# ? nil : [x + y.i, c]
    }.compact
  }.to_h
}

p maps.map { solve_b(_1, shelter_dist(_1)) }.inject(:*)

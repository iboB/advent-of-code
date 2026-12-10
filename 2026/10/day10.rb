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

def solve_b(map, starts, sd)
  # a* heuristic:
  # min steps to reach goal from here (max for an individual robot)
  minsteps = ->(ps) { sd.values_at(*ps).max }

  seen = {starts => 0}
  buckets = Hash.new { _1[_2] = [] } # per estimated cost (len + min steps)
  len = minsteps[starts]
  buckets[len] << starts

  while true
    len += 1 while buckets[len].empty?
    curs = buckets[len].shift # estimate-cheapest node
    next if seen[curs] + minsteps[curs] < len
    return seen[curs] if curs.all? { map[_1] == ?S }

    Dirs.each { |dir|
      nxts = curs.map { |cur|
        nxt = cur + dir
        map[nxt] ? nxt : cur
      }
      len = seen[curs] + 1
      next if seen[nxts] && seen[nxts] <= len
      seen[nxts] = len
      buckets[len + minsteps[nxts]] << nxts
    }
  end
end

puts File.read(?i).split("\n\n").map { |m|
  m.lines.flat_map.with_index { |l, y|
    l.strip.chars.map.with_index { |c, x|
      c == ?# ? nil : [x + y.i, c]
    }.compact
  }.to_h
}.map { |map|
  sd = shelter_dist(map)
  starts = map.select { _2 == ?@ }.keys
  [sd.values_at(*starts).sum, solve_b(map, starts, sd)]
}.transpose.map { _1.inject(:*) }

Dirs = [-1+0i, -1i, +1i, 1+0i]

def pathfind(map, starts, maxlen)
  seen = {starts => 0}
  bfs = [starts]
  while bfs.any?
    curs = bfs.shift

    Dirs.each { |dir|
      nxts = curs.map { |cur|
        nxt = cur + dir
        map[nxt] ? nxt : cur
      }

      next if seen[nxts]
      len = seen[nxts] = seen[curs] + 1
      next if len > maxlen
      return len if nxts.all? { map[_1] == ?S }

      # update maxlen based on the sum of pathfind results for each next position
      if nxts.size > 1
        maxlen = [maxlen, len + nxts.sum {
          map[_1] == ?S ? 0 : pathfind(map, [_1], maxlen)
        }].min
      end

      bfs << nxts
    }
  end
end

def solve(map)
  starts = map.select { _2 == ?@ }.keys

  # solution to part 1
  a = starts.sum { pathfind(map, [_1], 2**32) }

  # part 1 gives a worse-case estimate for part 2
  b = pathfind(map, starts, a)

  [a, b]
end

p File.read(?i).split("\n\n").map { |m|
  m.lines.flat_map.with_index { |l, y|
    l.strip.chars.map.with_index { |c, x|
      c == ?# ? nil : [x + y.i, c]
    }.compact
  }.to_h
}.map { solve _1 }.transpose.map { _1.inject(:*) }

Dirs = [-1+0i, -1i, +1i, 1+0i]

def pathfind(map, start)
  seen = {start => 0}
  bfs = [start]
  while bfs.any?
    cur = bfs.shift
    Dirs.each do |dir|
      nxt = cur + dir
      next unless map[nxt]
      next if seen[nxt]
      seen[nxt] = seen[cur] + 1
      return seen[nxt] if map[nxt] == ?S
      bfs << nxt
    end
  end
end


def solve(map)
  map.select { _2 == ?@ }.keys.sum { pathfind(map, _1) }
end

p File.read(?i).split("\n\n").map { |m|
  m.lines.flat_map.with_index { |l, y|
    l.strip.chars.map.with_index { |c, x|
      c == ?# ? nil : [x + y.i, c]
    }.compact
  }.to_h
}.map { |map| solve(map) }.inject(:*)

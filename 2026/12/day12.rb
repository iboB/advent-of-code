# as last year, the input is very tuned to make the solution possible
# every expansion has a single entrance per wall like the mundane mode

Right = 1 + 0i
Left = -1 + 0i
Down = 0 - 1i
Up = 0 + 1i
Dirs = [Up, Down, Left, Right]

Paths = Dirs.combination(2).to_a

def make_mid(dir) = (dir + 1 + 1i) * Mid

def find_paths(map, legend)
  ret = Hash.new { _1[_2] = {} }
  Paths.each { |s, e|
    start = make_mid(s)
    target = make_mid(e)
    seen = {start => 0}

    if !legend[map[start]]
      p [start, map]
      exit
    end

    # dijkstra
    q = [[0, start, legend[map[start]][s]]]
    w = while q.any?
      dist, pos, dirs = q.shift
      break dist + dirs[e] if pos == target
      dirs&.each { |dir, weight|
        next if weight.nil?
        new_pos = pos + dir
        new_weight = dist + weight
        next if !map[new_pos] || (seen[new_pos] && seen[new_pos] <= new_weight)
        seen[new_pos] = new_weight
        q << [new_weight, new_pos, legend[map[new_pos]][-dir]]
        q.sort_by!(&:first) # ain't nobody got time for a priority queue
      }
    end

    ret[s][e] = w
    ret[e][s] = w
  }
  ret
end

rec, cur = File.read(?i).split('Room "')[1..].map { |r|
  name = r[0]
  rec, mun = r.split("\n\n")[1..].map {
    _1.lines.flat_map.with_index { |line, y|
      line.strip.chars.map.with_index { |char, x|
        [x + y.i, char]
      }
    }.to_h
  }
  [[name, rec], [name, mun]]
}.transpose.map(&:to_h)

Mid = cur.values[0].keys.max_by(&:real).real / 2

legend = {?# => {}, ?. => Dirs.permutation.map { |p, *r| [p, r.map { [_1, 1] }.to_h] }.to_h }
(9 + 1).times {
  legend = cur.transform_values { |v| find_paths(v, legend) }
  cur = rec
}

p legend[?T][Left][Right] - 1

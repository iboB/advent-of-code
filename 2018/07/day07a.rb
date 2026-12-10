graph = Hash.new { _1[_2] = {in: [], out: []} }

File.readlines('input.txt').each { |l|
  a, b = l.scan(/ \w /).map(&:strip)
  graph[a][:out] << b
  graph[b][:in] << a
}

# basic topological sort

order = []
bfs = graph.select { _2[:in].empty? }.map(&:first)

loop do
  bfs.sort!
  step = bfs.shift
  order << step
  graph[step][:out].each do |s|
    graph[s][:in].delete(step)
    bfs << s if graph[s][:in].empty?
  end
  break if bfs.empty?
end

p order.join

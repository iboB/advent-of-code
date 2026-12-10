graph = Hash.new { _1[_2] = {in: [], out: []} }
nodes = Set[]

File.readlines('input.txt').each { |l|
  a, b = l.scan(/ \w /).map(&:strip)
  graph[a][:out] << b
  graph[b][:in] << a
  nodes.merge([a, b])
}

# nodes.each { graph[_1][:cost] = _1.ord - 'A'.ord + 61 }
nodes.each { graph[_1][:cost] = _1.ord - 'A'.ord + 1 }

# basic topological sort

class Worker
  def initialize(g) = @graph = g

  def work
  end

  def try_take
    k, v = @graph.find { _2[:in].empty? }
    return unless k
    @graph.delete(k)
    @job = k
    @time = v[:cost]
  end

  def tick()
    if @job
      work
    else
      try_take
    end
  end
end

bfs = graph.select { _2[:in].empty? }.map(&:first)

# loop do
#   bfs.sort!
#   step = bfs.shift
#   order << step
#   graph[step][:out].each do |s|
#     graph[s][:in].delete(step)
#     bfs << s if graph[s][:in].empty?
#   end
#   break if bfs.empty?
# end

# p order.join

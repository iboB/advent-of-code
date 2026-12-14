graph = Hash.new { _1[_2] = {in: [], out: []} }
nodes = Set[]

File.readlines('input.txt').each { |l|
  a, b = l.scan(/ \w /).map(&:strip)
  graph[a][:out] << b
  graph[b][:in] << a
  nodes.merge([a, b])
}
nodes.each { graph[_1][:cost] = _1.ord - 'A'.ord + 1 + 60 }

class Worker
  def initialize(g) = @graph = g

  def work
    return unless @job
    @time -= 1
    return if @time > 0
    @out.each { @graph[_1][:in].delete(@job) }
  end

  def try_take
    return if @time && @time > 0
    @time = 0
    @job, v = @graph.select { _2[:in].empty? }.min_by { _1 }
    return unless @job
    @graph.delete(@job)
    @time = v[:cost]
    @out = v[:out]
  end

  attr_reader :job
end

workers = Array.new(5) { Worker.new(graph) }

time = 0
loop do
  workers.each { _1.work }
  workers.each { _1.try_take }
  break unless graph.any? || workers.map(&:job).any?
  time += 1
end

p time

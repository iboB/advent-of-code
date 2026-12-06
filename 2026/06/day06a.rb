nodes = Hash.new { _1[_2] = [] }

File.readlines(?i).map {
  n, *l =_1.scan(/\d+/).map(&:to_i)
  l.each { |x|
    nodes[n] << x
    nodes[x] << n
  }
}

# peel off edges until one node remains
while nodes.size > 1
  edge = nodes.select { _2.size < 4 }
  edge.each { |n, l|
    l.each { nodes[_1].delete(n) }
    nodes.delete(n)
  }
end

p nodes.keys.first


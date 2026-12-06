nodes = Hash.new { _1[_2] = [] }

File.readlines(?i).map {
  n, *l =_1.scan(/\d+/).map(&:to_i)
  l.each { |x|
    nodes[n] << x
    nodes[x] << n
  }
}

coords = {}
line = []
# corner
c, cur, _ = nodes.find { _2.size == 2 }.flatten

pos = 0
coords[c] = pos
line << c
nodes.delete(c)

# edge
while true
  pos += 1
  coords[cur] = pos
  line << cur
  links = nodes[cur]
  nodes.delete(cur)
  break if links.size == 2
  cur = links.find { (2..3) === nodes[_1].size }
  links = nodes[cur]
end

line.each { nodes.delete(_1) }

while nodes.any?
  pos = (pos.imag + 1).i
  line.map! { |n|
    cur = nodes.find { _2.include? n }.first
    nodes.delete(cur)
    coords[cur] = pos
    pos += 1
    cur
  }
end

p1 = coords[1]
p2 = coords[2]
p3 = coords[3]

t1 = 47 + 30i
t2 = 29 + 59i
t3 = 56 + 35i

a = (t2 - t1) / (p2 - p1)
b = t1 - a * p1

if (p3 - p1) / (p2 - p1) != (t3 - t1) / (t2 - t1)
  a = (t2 - t1) / (p2.conj - p1.conj)
  b = t1 - a * p1.conj
end

p a * coords[2026] + b

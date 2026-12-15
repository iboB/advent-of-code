def read_node(ar)
  nc = ar.shift
  nm = ar.shift
  children = nc.times.map { read_node(ar) }
  meta = nm.times.map { ar.shift }
  { children: children, meta: meta }
end

def sum_meta(node) = node[:meta].sum + node[:children].sum { sum_meta(_1) }

def compute_value(node)
  return node[:value] if node[:value]
  if node[:children].empty?
    node[:value] = node[:meta].sum
  else
    cv = node[:children].map { compute_value(_1) }
    node[:value] = node[:meta].sum { cv[_1 - 1] || 0 }
  end
end

input = File.read(?i).split.map(&:to_i)
root = read_node(input)

p sum_meta(root)
p compute_value(root)

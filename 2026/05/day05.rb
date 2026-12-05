class Bksp
  def call(n) = n / 10
end

class Oct
  def call(n) = n.to_s(8).to_i
end

class Enter
  def initialize(i) = @i = i
  def call(n) = n * 10 + @i
end

class Mul
  def initialize(i) = @i = i
  def call(n) = n * @i
end

class Div
  def initialize(i) = @i = i
  def call(n) = n / @i
end

class Rep
  def initialize(s, t)
     @s, @t = s, t
  end
  def call(n) = n.to_s.gsub(@s, @t).to_i
end

Ops = File.read(?i).strip.split.map {
  case _1[1..-2]
  when "bksp"      then Bksp.new
  when "oct"       then Oct.new
  when /^([0-9])$/ then Enter.new($1.to_i)
  when /\*([0-9])/ then Mul.new($1.to_i)
  when /\/([0-9])/ then Div.new($1.to_i)
  when /([0-9])->([0-9])/ then Rep.new($1, $2)
  end
}

$a = Set.new
def a(n, d)
  $a << n
  return if d == 3
  Ops.each { a(_1.call(n), d + 1) }
end

a(0, 0)
p $a.sum

$b = Set[0]
# stack level too deep :(
# def b(n)
#   Ops.each {
#     nn = _1.call(n)
#     next if nn > 9999 || $b === nn
#     $b << nn
#     b(nn)
#   }
# end
# b(0)

bfs = [0]
while bfs.any?
  n = bfs.shift
  Ops.each {
    nn = _1.call(n)
    next if nn > 9999 || $b === nn
    $b << nn
    bfs << nn
  }
end

p $b.sum

class Op
  def initialize(m = nil) = @memo = m
  def get = @memo || (@memo = compute)
end

class Between < Op
  def initialize(a, b)
     @a, @b = a, b
  end
  def compute = (Ops[@a].get + Ops[@b].get) / 2
end

class From < Op
  def initialize(offset, a)
    @offset, @a = offset, a
  end
  def compute = Ops[@a].get + @offset
end

Ops = File.readlines(?i).map { |l|
  k, *cmd = l.strip.split(/ |,/)
  [k, case cmd[1]
    when 'at' then Op.new(cmd[2].to_i + cmd[3].to_i.i)
    when 'between' then Between.new(cmd[2], cmd[4])
    else From.new(cmd[1].to_i + cmd[2].to_i.i, cmd[4])
  end]
}.to_h

p Ops['SHOVEL'].get.rect

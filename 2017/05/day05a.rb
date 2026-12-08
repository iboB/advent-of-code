is = File.readlines(?i).map(&:to_i)

i = 0
steps = 0
while (0...is.size) === i
  ni = i + is[i]
  is[i] += 1
  i = ni
  steps += 1
end
p steps

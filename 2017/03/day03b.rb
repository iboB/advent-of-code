Dirs = [
  -1 + -1i, -1 +  0i, -1 +  1i,
   0 + -1i,            0 +  1i,
   1 + -1i,  1 +  0i,  1 +  1i,
]
WalkDirs = [1 + 0i, -1i, -1 + 0i, 1i]
def wd(i) = WalkDirs[i % WalkDirs.size]

# walk and compute
def solve
  vals = Hash.new(0)
  vals[0i] = 1

  pos = 0i
  (0..).map { |i|
    len = i / 2 + 1
    dir = wd(i)
    len.times {
      pos += dir
      val = Dirs.sum { vals[pos + _1] }
      return val if val > 368078
      vals[pos] = val
    }
  }
end

p solve

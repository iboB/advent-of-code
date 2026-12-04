input = File.readlines(?i).map { _1.strip.chars }

def test_split(seq, len)
  agg = [??] * len
  seq.each_slice(len) { |slice|
    agg = agg.zip(slice).map {
      next _1 if _1 == _2 || _2 == ?? || !_2
      next _2 if _1 == ??
      return nil
    }
  }
  len
end

def solve(seq) = (1..seq.length).find { test_split(seq, _1) }

# a
p input.sum { solve _1 }

# b
p solve input.inject(:+)

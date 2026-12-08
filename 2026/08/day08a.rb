str, *sl = File.readlines(?i).map { _1.split(?:)[-1].strip }
start, length = sl.map(&:to_i)
(0..).find { (str += str[_1, _1 + 1].reverse).size >= start + length }
puts str[start - 1, length]

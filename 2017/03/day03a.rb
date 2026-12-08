A = 368078

ring = Math.sqrt(A / 4.0).ceil
ring -= 1 if ring * (ring - 1) * 4 >= A - 1
ring_start = ring * (ring - 1) * 4 + 1
ring_pos = A - ring_start
len = ring * 2
offset = ring_pos % len

p ring + (offset - len / 2).abs

inp = "test03.txt"
inp = "input03.txt"
f = File.join(__dir__, inp)

tree = "#".ord
tree_x = []
tree_y = []
tree_ll = {}
w = nil
h = 0
File.foreach(f) do |line|
  row = line.chomp
  w ||= row.bytesize
  row.each_byte.with_index do |cell, x|
    if cell == tree
      tree_x << x
      tree_y << h
      tree_ll[h * w + x] = true
    end
  end
  h += 1
end

treeeeee = lambda do |x, y|
  x >= 0 && x < w && y >= 0 && y < h && tree_ll.key?(y * w + x)
end

res = 0
temp = tree_x.length

temp.times do |i|
  x1 = tree_x[i]
  y1 = tree_y[i]
  j = i + 1
  while j < temp
    x2 = tree_x[j]
    y2 = tree_y[j]
    dx = x2 - x1
    dy = y2 - y1
    # + 90 degrees
    fx = x1 - dy
    fy = y1 + dx
    gx = x2 - dy
    gy = y2 + dx
    if treeeeee.call(fx, fy) && treeeeee.call(gx, gy)
      res += 1
    end
    # - 90 degrees
    fx = x1 + dy
    fy = y1 - dx
    gx = x2 + dy
    gy = y2 - dx
    if treeeeee.call(fx, fy) && treeeeee.call(gx, gy)
      res += 1
    end
    j += 1
  end
end

puts (res / 4)
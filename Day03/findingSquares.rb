inp = "test03.txt"
inp = "input03.txt"
f = File.join(__dir__, inp)
grid = File.readlines(f, chomp: true)

w = grid.first.bytesize
h = grid.length
tree = "#".ord
res = 0
h.times do |y|
  w.times do |x|
    next unless grid[y].getbyte(x) == tree
    temp = [h - 1 - y, w - 1 - x].min
    1.upto(temp) do |s|
      bot = y + s
      r = x + s
      next unless grid[bot].getbyte(r) == tree
      next unless grid[y].getbyte(r) == tree
      next unless grid[bot].getbyte(x) == tree
      res += 1
    end
  end
end

puts res

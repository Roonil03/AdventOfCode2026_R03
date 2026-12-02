inp = "test02.txt"
inp = "input02.txt"
f = File.join(__dir__, inp)
cols = { "r" => 0, "o" => 1, "y" => 2, "g" => 3, "b" => 4, "v" => 5 }
pos = 0
res = 0
File.open(f, "r") do |ff|
  ff.each_char do |ins|
    next if ins.match(/\s/)
    dest = cols[ins]
    n = (dest - pos) % 6
    n = 6 if n.zero?
    res += n
    pos = dest
  end
end

puts res
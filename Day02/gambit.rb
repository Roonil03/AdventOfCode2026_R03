inp = "test02.txt"
inp = "input02.txt"
f = File.join(__dir__, inp)
cols = { "r" => 0, "o" => 1, "y" => 2, "g" => 3, "b" => 4, "v" => 5 }
count = Array.new(6, 0)
File.open(f, "r") do |ff|
  ff.each_char do |ins|
    next if ins.match?(/\s/)
    id = cols[ins]
    count[id] += 1
  end
end
pos = 0
rem = count.sum
res = 0
while rem.positive?
  6.times do |bs|
    cand = (pos - bs) % 6
    next if count[cand].zero?
    res += 6 - bs
    count[cand] -= 1
    pos = cand
    rem -= 1
    break
  end
end

puts res
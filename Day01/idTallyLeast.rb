inp = "test01.txt"
inp = "input01.txt"

f = File.join(__dir__, inp)
freq = Hash.new(0)

File.foreach(f) do |line|
  line.split.each do |token|
    id = Integer(token, 10)
    freq[id] += 1
  end
end

res = freq.min_by(3){ |id, count| [count, -id] }.map(&:first)
puts res.reduce(1, :*)
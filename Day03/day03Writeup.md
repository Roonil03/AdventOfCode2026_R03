# Day 03 Writeup:
## Language Used: `Ruby`
### Part 1:
Well, we finally reached the diagram questions. We are starting with another grid type question, finding how many squares can be formed.  
I found the easiest solution to find this was to find the diagnal element present, from the top-left of the square. 

From that position, we can check each possible square size that fills inside the map.  
When all four corners contain it, we add one to the count:
```ruby
1.upto(temp) do |s|
    bot = y + s
    r = x + s
    next unless grid[bot].getbyte(r) == tree
    next unless grid[y].getbyte(r) == tree
    next unless grid[bot].getbyte(x) == tree
    res += 1
end
```
And with that, we get our answer for this problem statement.

### Part 2:
Well, this rotating thing got really annoying.

The first thing that I thought of was to continue with this approach, and to just tilt it in the opposite two directions as well, thus getting this:
```ruby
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
```
The `treeeee` function is called basically calculates if that `(x, y)` point is an point required.

However, I realized that this counting was giving 4 times the actual answer.

While trying to calculate the actual reason as to why it was calculating it 3 times more; it hit me with a realization that each of the squares are counted based on it's four sides here, and this it gives us four times the right answer.

Thus, we just divide the total answer by 4 to give the right answer:
```ruby
puts (res / 4)
```

### Here are the solution codes:
- [Part 1](./findingSquares.rb)
- [Part 2](./twistedSquares.rb)
# Day 02 Writeup:
## Language Used: `Ruby`
### Part 1:
This time, we deal with `mod` type problem, where we have to calculate number of steps.  
The simple premise that this entire challenge works on is:
```ruby
(dest - cur) % 6
```
mapping to the 6 different colors that we have for this challenge.
```text
Red => 0
Orange => 1
Yellow => 2
Green => 3
Blue => 4
Violet => 5
```
We just need to remember to utilize 6 when the result in the equation returns as 0; such that they map properly.

Solving it gives us the answer we require.

### Part 2:
This time, we need to count how many instructions of each color remain.  
Thus, at each move, we have to check the available colors in order of distance from the current position.

Thus, we use the first color with a remaining instruction, add that distance, decrease the `remaining` count and then update the position:
```ruby
cand = (pos - bs) % 6
next if count[cand].zero?
res += 6 - bs
count[cand] -= 1
pos = cand
rem -= 1
```
and thus, we solve it and get our answer.

### Here are the solution codes:
- [Part 1](./waypointing.rb)
- [Part 2](./gambit.rb)
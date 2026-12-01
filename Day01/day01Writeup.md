# Day 01 Writeup:
## Language Used: `Ruby`
### Part 1:
We start a new chapter of Advent of Code, with a new simple problem.  
This time, the problem solution seems to be quite simple. All you need to do is count the number of elements utilizing a Frequency hashmap, and then converting that hashmap into a heap, such that you can easily peak out the top 3 elements by nature of how a heap works.

This became much easier in `Ruby`, thanks to it being an enumerable. Thus, we can set it up to utilize the [max_by](https://ruby-doc.org/core-3.1.1/Enumerable.html#method-i-max_by) to get the top 3 of the answer.
```ruby
res = freq.max_by(3){ |id, count| [count, -id] }.map(&:first)
```
And with that, we get our answer!

### Part 2:
This part was also surprisingly easy. Since we are using the enumerator that is inbuilt, instead of `max_by`, we can utilize `min_by` to get the answer.
```ruby
res = freq.min_by(3){ |id, count| [count, -id] }.map(&:first)
```
Thus, utilizing the [min_by](https://ruby-doc.org/core-3.1.1/Enumerable.html#method-i-min_by), we could easily solve this part as well very easily.

### Here are the solution codes:
- [Part 1](./idTallyMost.rb)
- [Part 2](./idTallyLeast.rb)

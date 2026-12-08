# notes - 2025

## Day 1
This gave me a surprising amount of trouble for a Day 1 problem. I'm _sure_ there's a mathematical way to solve Part 2 - floor division should give the number of times that the lock passes 0. But I got frustrated trying to account for edge cases like the dial landing at zero.

I did realize after the fact that my  initial test cases were slightly wrong, I failed to notice in the example that when the dial _lands_ at 0 it should still count. Maybe worth another shot.

Ok, messed with it a little - there's still some sort of edge case tripping up my naive math approach.

So anyway, as the comment in the code says, fuck it, loop. Feels a bit wasteful but whatever, it's day 1.

Oh, also this bit of code is cute. too cute for production code, probably, but what the hell, it's AOC.

```
    op = case direction do
      "L" ->
        &-/2
      "R" ->
        &+/2
    end
```

## Day 2
So, initial thoughts:

Obviously the ranges of numbers are very large, so we don't want to have to check all the numbers in each of them.

(though the biggest seem to have about 200,000 numbers in the range, which isn't inconceivable to just brute force)

one way we could lop off some calculation though is that there seems to usually be a part of the range that won't change (e.g. if you have 211201972 to 211290125) you know the first digits will always be 2112.)

Detecting repetitions is interesting too, they could conceivably be any size up to 1/2 the overall length of the number

I say, let's try an experiment or two.

For my input, I would need to check 2,596,003 possible numbers. That's a lot, but computers are fast - but I think the problem is going to be that there's probably some kind of recursion involved.

So, I was thinking, there are definitely a few ways to like, narrow down, but i'm not sure how to generalize it.

But take this range from my input: {22,42}

22 is one of the numbers
A repetition can only be as long as half the total string
so i guess we'd figure n=1 for this input
and then figure out ... the first possible rep, 22
the next possible is 33
then the next candidate start digit is 4, that would be 44, but that's outside the range, so you'd be done.

let's think about a bigger number

{422394377, 422468141}

notice something interesting, number is 9 digits long
so the repetition can't be 4 long. it has to be a number which divides evenly into this number. in fact, here, it can only be 3 long, right?

actually, no - in fact, an invalid ID is: "any ID which is made only of some sequence of digits repeated twice". (though i bet the part 2 is "any number of repetitions...)


side note: there are tuples {a,b} in the input for which len(a) != len(b) (where len is the number of digits in the number), which has some implications

so if it's gotta be repeated twice, that changes things. first off, no pair in which both numbers have an uneven length can hold any "invalid" ids

since the numbers must repeat twice and twice only (for now) that means that for any given pair there are a limited number of possible lengths of the two chunks

another note from examining the input - there are no pairs in the input for which the digit length of the two numbers varies by more than one

i.e. for all (a,b) in input, len(a) - len(b) <= 1

this means that for pairs with len(a) != len(b) you can essentially cut off a big part of the range (that portion of the range which has uneven len)

honestly though i don't even know if all this elimination stuff is needed, i think there may be a sort of generic solution which probably just runs fast enough on an arbitrary pair that optimizing up front is a waste of time

(1 year later: well. never came back to it. wip stuff on `2025-day2` branch if we ever want it.)
# Day 02 · Fulminating Farmland

[Solver](../../Sources/Day02.swift) · [Tests](../../Tests/Day02Tests.swift) · [Puzzle](https://adventofcode.com/2026/day/2)

## Context and status

- Day 2, Parts 1 and 2, solved on 2026-12-02.
- Status: personal answers confirmed. The site accepted both.
- Help used: implementation. I was in a meeting, so I asked for direct explanations and watched Claude write and then refactor both parts. I did not work this one out myself, which is why the retry below matters.

## What made the problem clearer

- Goal and the clue that mattered: the waypoints repeat in the order `roygbv`, the robot starts on red, and each letter of the program sends it forward to the next waypoint of that color. Asking for the color it is already on is a full lap of 6, never 0.
- Representation and invariant: each color becomes its index in `roygbv`, 0 through 5. The robot's state is one number, its current index. Nothing else about the past matters.
- Why the approach fits: a hop is `(to - from + 5) % 6 + 1`. Plain `(to - from) % 6` would give 0 for the same color and can go negative in Swift. Shifting by 5 before the `% 6` and adding 1 after it moves the range from 0...5 to 1...6.
- Part 2 keeps the same letters but lets the robot pick the order: before every move it uses the remaining letter that takes it farthest. Only the count of each color matters, not where the letters sat in the program.
- Time/space costs: Part 1 is O(n) for n letters. Part 2 is O(n log n) as written because it sorts. The first version counted colors instead and was O(n). Space is O(n) either way.

## A mistake or useful alternative

- First shape: Part 1 was a loop with a running position and total. Part 2 kept a count per color and, for every letter, stepped backward from the current color until it found one with letters left.
- What challenged it: tracing the rule by hand. The farthest hop is always the current color again (6). When that runs out, the next best is the color one step behind (5), then two behind (4). So the robot only ever moves backward, and it empties each color before leaving it.
- What changed and why: that trace is one backward lap from red: every red, then violet, blue, green, yellow and orange. Part 2 became "sort the program into that order, then measure it with Part 1's distance". Both parts now share one `distance(of:)` built on `zip([0] + route, route)`, which pairs each stop with the one before it.

The puzzle's walkthrough total of 32 is for its six-letter example. It is not the personal answer, which comes from running the same rule on the real input.

## Is the rule actually the best order?

The puzzle gives the rule; it doesn't ask me to prove it finds the longest route. I checked anyway, on 3,000 random programs of up to 7 letters, by trying every ordering: the backward-lap order matched the best one every time. The reason is that every change of color costs as many waypoints as the robot steps backward, and the steps backward have to add up to at least the distance from red to the farthest-back color in the program. One backward lap spends exactly that and no more.

## Evidence

- `./test 2`: 4 tests in 1 suite passed. The two example tests are parameterized with four puzzle examples each, and the two solution tests use the personal input. No skips.
- `./lint`: 0 violations.
- The site accepted both answers, and the refactor gives the same two answers as the first version.
- Sort versus step-by-step greedy: equal on 20,000 random programs, in a throwaway script that is not in the repo. The all-orderings check above was also a throwaway script.
- Timings: `./run 2` printed 0.087 ms for Part 1 and 0.075 ms for Part 2 on one release run after the refactor. The loop version printed about 0.02 ms and 0.06 ms on earlier single runs. These are not a benchmark; the only fair reading is that both are far below anything that matters at this input size.

## Next time

- Signal I want to recognize: positions on a ring mean modular arithmetic, and "a full lap, not zero" means shift before the `%` and add 1 after. When a greedy rule only looks at what is left, trace it on a tiny case before coding it. The trace may show it is just a sort.
- Small variation to retry without the old code: write the hop formula from memory for a ring of 12 where the same position counts as 12, then check it on a same-position hop, a one-step hop and a wrap-around hop. Exercise 1 in [practice sessions](../practice.md) is the closest toy version.
- Open question: is the pipeline version measurably slower than the loops? Exercise 6 in [practice sessions](../practice.md) describes how to measure that fairly. Not measured.

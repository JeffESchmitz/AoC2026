# Day 02 · Fulminating Farmland

[Solver](../../Sources/Day02.swift) · [Tests](../../Tests/Day02Tests.swift) · [Puzzle](https://adventofcode.com/2026/day/2)

## Context and status

- Day 2, Parts 1 and 2, solved on 2026-12-02.
- Status: personal answers confirmed; both accepted.

## What made the problem clearer

- Goal: waypoints repeat as `roygbv` starting on red; each program letter advances to the next matching color, where staying on the current color is a full lap of 6, not 0.
- State: map colors `r` through `v` to indices `0...5`. The robot's state is just its current index.
- Hop math: `(to - from + 5) % 6 + 1` avoids 0 on same-color hops and negative remainders in Swift, mapping values from `0...5` to `1...6`.
- Part 2 rule: pick the remaining letter giving the longest hop at each step. Only color counts matter, not original letter order.
- Complexity: Part 1 is O(n) time and O(n) space. Part 2 is O(n log n) time as sorted (O(n) in the initial color-counting version) and O(n) space.

## A mistake or useful alternative

- Initial design: Part 1 looped with running position and distance; Part 2 tracked color counts and stepped backward per move for the next available color.
- Key trace: choosing the farthest remaining hop always prefers the current color (6), then one step back (5), two back (4), and so on—so movement is strictly backward, emptying each color before moving on.
- Refactor: Part 2 reduces to sorting letters in backward-lap order from red (`r`, `v`, `b`, `g`, `y`, `o`) and passing the route to a shared `distance(of:)` over `zip([0] + route, route)`.

The puzzle's walkthrough total of 32 applies to its six-letter example, not the personal answer from the full input.

## Is the rule actually the best order?

Unproven by the puzzle prompt, but verified across 3,000 random programs (up to 7 letters) against all permutations: backward-lap order matched the maximum every time. Each color transition costs backward steps at least equal to the distance from red to the farthest-back color used, and a single backward lap hits that bound without extra transitions.

## Evidence

- `./test 2`: 4 tests passed with 0 skips (parameterized tests with 4 examples each for Parts 1 and 2, plus 2 input tests).
- `./lint`: 0 violations.
- Cross-checks: both answers accepted; refactored code matches initial output; sort vs. step-by-step greedy agreed on 20,000 random programs in a throwaway script (not in repo).
- Timings (`./run 2`, release, single runs, non-benchmark): 0.087 ms (Part 1) and 0.075 ms (Part 2) after refactoring vs. ~0.02 ms and ~0.06 ms for the initial loops—all negligible at this input size.

## Next time

- Pattern signal: ring positions use modular arithmetic; shift by `N - 1` before `% N` and add `1` after for `1...N` hops. Trace greedy rules on small inputs to spot equivalent sorts.
- Practice variation: write the `1...12` hop formula from memory and test same-color, +1, and wrap-around cases (`[practice sessions](../practice.md)`, Exercise 1).
- Open question: is the pipeline refactor measurably slower than loops (`[practice sessions](../practice.md)`, Exercise 6)? Not measured.

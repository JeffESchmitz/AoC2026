# Day 03 · Foggy Forest

[Solver](../../Sources/Day03.swift) · [Tests](../../Tests/Day03Tests.swift) · [Puzzle](https://adventofcode.com/2026/day/3)

## Context and status

- Day 3, Parts 1 and 2, solved on 2026-12-03.
- Status: personal answers confirmed. The site accepted both.
- Help used: implementation. Part 1 started in coach mode in a cloud session, where I picked AoCTools' `Grid` for parsing, and then I asked Claude to solve it and explain it. Claude wrote Part 2 directly, then refactored both parts into one function when I asked for concise, idiomatic Swift.

## What made the problem clearer

- Goal and the clue that mattered: count every set of four trees that sit at the corners of a square. Part 1 allows only grid-aligned squares. Part 2 drops "grid-aligned", so squares can be tilted.
- Representation and invariant: the trees as a `Set<Point>`, parsed with AoCTools' `Grid<Bool>`. Ground and off-map points are simply not in the set, so there are no bounds checks.
- Why the approach fits: two trees fix one side of a square as a vector, `side = next - corner`. Turning it a quarter, `side.rotated(by: 90)`, gives the next side, so the other corners are `corner + turn` and `next + turn`. With made-up trees at (1, 0) and (3, 1), the side is (2, 1), the turn is (-1, 2), and the other corners are (0, 2) and (2, 3).
- Counting each square once: going around a square, its sides are one vector turned 0, 1, 2 and 3 quarters, which point into four different quadrants. Exactly one has x > 0 and y >= 0, so keeping only that side counts the square once. In the example, (2, 1) passes and (-1, 2), (-2, -1) and (1, -2) don't.
- Part 1 is a special case of Part 2: an upright square's counted side is its top side, (s, 0). Part 1 keeps `side.y == 0`, Part 2 keeps `side.y >= 0`, and both call the same `squares(countingSide:)`.
- Time/space costs: O(T²) pairs for T trees, each a few arithmetic steps and at most two set lookups. Space is O(T). My map has under 2,000 trees, so under 4 million pairs.

## A mistake or useful alternative

- First shape: Part 1 fixed a square by its top-left tree and a side length. For every tree it tried each length that still fit on the map and checked the other three corners. That is O(T·W) for map width W, and it needed the map's bounds.
- What challenged it: that loop only steps along the axes. A tilted square's side isn't a step along one axis, so Part 2 needed a different way to name a square.
- What changed and why: Part 2 names a square by a pair of trees instead. The refactor then noticed that Part 1's top side is just a pair with y == 0, so the corner-and-length loop went away and both parts became one function with different side filters. The cost is that Part 1 now checks every pair: it went from about 3 ms to about 33 ms, which doesn't matter at this size.
- Another way to count once: keep every pair whose turned corners are trees and divide by 4. That works too, but it has to skip a tree paired with itself. The zero side turns into zero, so all four "corners" are the same tree and the check passes. The x > 0 filter excludes that case for free.

## Evidence

- `./test 3` (release): 4 tests in 1 suite passed. The two example tests are parameterized, with 8 grid-aligned examples and 9 rotated ones, and the two solution tests use the personal input. No skips. This ran with Swift 6.4.2 in a Linux VM on the Mac mini, not with Xcode, in a throwaway copy of the repo where the dependency's SwiftLint build plugin (which can't start on that VM) was replaced with a no-op.
- SwiftLint 0.65.1 with the repo's `.swiftlint.yml`: 0 violations in `Day03.swift`, and 0 in `Day03Tests.swift` under the same rules. Run in a Linux container, not as `./lint` on the Mac.
- The site accepted both answers.
- Cross-checks in throwaway Python scripts, not in the repo: Part 1 gave the same answer from the corner-and-length loop and from a brute force over every cell and side length. For Part 2, the pair method matched a brute force over every set of four trees (four equal sides and two equal diagonals) on all the examples, then gave the same answer as the Swift code on the personal input.
- The rotated count of 6 for Part 1's five-square example isn't published by the puzzle. It comes from that brute force and a hand check: the five upright squares plus one tilted square through the edge midpoints.
- Timings: `./run 3`, release, in the same Linux VM. Before the refactor, one run printed 3.4 ms for Part 1 and 58.7 ms for Part 2. After it, three runs printed about 33 ms and 51 ms, each within 1 ms of the others. These are not a benchmark, and not measured on macOS.

## Next time

- Signal I want to recognize: "at any rotation" means treat points as vectors. A pair of points gives one side, and a quarter turn gives the rest. When a search finds the same shape several times, keep one canonical side or divide by the count, and watch for degenerate cases like a zero-length side. Also check whether Part 1 is just a filter on Part 2's search.
- Small variation to retry without the old code: count right isosceles triangles whose right angle is at a tree, at any rotation. It is the same pair-plus-quarter-turn idea with one corner fewer. Work out how many times each triangle gets found before writing the count.
- Open question: could Part 2 avoid generating the three-quarters of pairs that the side filter rejects, for example by sorting the trees first? Not tried.

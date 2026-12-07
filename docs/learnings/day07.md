# Day 07 · Lava Flows

[Solver](../../Sources/Day07.swift) · [Tests](../../Tests/Day07Tests.swift) · [Puzzle](https://adventofcode.com/2026/day/7)

## Context and status

- Day 7, Parts 1 and 2, solved on 2026-12-06.
- Status: personal answers confirmed. The site accepted both.

## What made the problem clearer

- Goal: each line describes a named location in one of three ways: at fixed coordinates, a step away from another location, or exactly halfway between two others. Part 1 wants the SHOVEL. Part 2 wants the location named X.
- The clue that mattered: some locations are described by more than one line, and X can't be reached by following lines one at a time, forward or backward. It sits in a group of locations that only pin each other down together.
- Representation: every line is an equation. `B is +17,-161 from A` says B - A = (17, -161), and `A is between Y and Z` says 2A - Y - Z = (0, 0). The equations are solved together by substitution, with exact fractions so that halves never get rounded. A location is pinned down when its equation mentions nothing else.
- Time/space costs: about 800 equations, each substituted into the others once. The whole solve takes about 13 ms.

## A mistake or useful alternative

- Part 1 first filled in locations round by round, taking any line whose starting points were already known. That found the SHOVEL but could never find X, so one solver now answers both parts.
- The input guard blocked a commit because a made-up test line happened to share 16 characters with a line of real input. Renaming the made-up locations fixed it. Made-up data can still collide with input.
- `fastIntegers()` reads each line's pair of numbers, which replaced a hand-written pair parser.

## Evidence

- `./test 7` (release): 4 tests in 1 suite passed, no skips. This ran with Swift 6.4.2 in a Linux VM on the Mac mini, not with Xcode.
- SwiftLint 0.65.1 with the repo's `.swiftlint.yml`: 0 violations in `Day07.swift`. Throwaway Python scripts with exact fractions, not in the repo, gave the same answers for four different line orders.

## Next time

- Signal I want to recognize: when a value can't be reached by following rules one at a time, treat every rule as an equation and solve them together. It is Day 4's unknowns again, with more of them. Use exact fractions as soon as halves appear.
- Small variation to retry without the old code: solve these by hand, then say why no single line gets you started: `A is at 6,4`, `A is between Y and Z`, `Z is +4,-4 from Y`.

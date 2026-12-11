# Day 11 · Sprawling Warehouse

[Solver](../../Sources/Day11.swift) · [Tests](../../Tests/Day11Tests.swift) · [Puzzle](https://adventofcode.com/2026/day/11)

## Context and status

- Day 11, Parts 1 and 2, solved on 2026-12-10.
- Status: personal answers confirmed. The site accepted both.

## What made the problem clearer

- Goal: a program for a machine with one register. An instruction adds a number, or replaces the register with a number minus the register, and may run only when the register is below or above a limit. Part 1 runs it once, starting from 2026. Part 2 counts every starting value that ends on 2026.
- The clue that mattered: both operations can be undone, so Part 2 runs the program backward from 2026. The count is far too large to list one value at a time, so the values are kept as ranges.

## Evidence

- `./test 11` (release): 4 tests in 1 suite passed, no skips. Each part runs on the puzzle's example. This ran with Swift 6.4.2 in a Linux VM on the Mac mini, not with Xcode.
- SwiftLint 0.65.1 with the repo's `.swiftlint.yml`: 0 violations in `Day11.swift`. A throwaway Python script, not in the repo, counted forward instead of backward and gave the same Part 2 answer.

## Next time

- Signal I want to recognize: "how many inputs give this output" with steps that can be undone means working backward from the output, with ranges in place of single values.

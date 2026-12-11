# Day 09 · Peaceful Parlor

[Solver](../../Sources/Day09.swift) · [Tests](../../Tests/Day09Tests.swift) · [Puzzle](https://adventofcode.com/2026/day/9)

## Context and status

- Day 9, Parts 1 and 2, solved on 2026-12-09.
- Status: personal answers confirmed. The site accepted both.

## What made the problem clearer

- Goal: a grid of circuit traces where most tiles are damaged. Every trace connects in exactly two directions. Part 1 deduces what it can and adds up a print time for the traces it knows. Part 2 repairs every trace so that they all form one closed loop.
- The clue that mattered: Part 1 is local. A tile's four neighbors settle it, when two sides must connect or only two still can. Part 2 is global. "One loop" is a fact about the whole board that no tile can see from its neighbors.
- Representation and invariant: every trace tile keeps the set of shapes it could still be, and a tile is decided when one shape is left. Rule 1 drops a shape that no shape of a neighbor agrees with. Rule 2 stops a chain of settled wires from closing into a loop that leaves tiles out.
- Why the approach fits: rule 1 alone is Part 1. For Part 2 the two rules settle most of the board, and a search finishes it: pick the tile with the fewest shapes left, try each one, and back out of any that leads to a contradiction.
- Time/space costs: one set of at most six shapes per tile. Both parts together take about 120 ms on my board.

## A mistake or useful alternative

- The two rules don't finish Part 2 by themselves, on the examples or on my board. Guessing was needed for the tiles still open.
- Part 1 was first written as its own rule on single tiles. It was replaced by the shared model after Part 2, and the accepted Part 1 answer still comes out.

## Evidence

- `./test 9` (release): 4 tests in 1 suite passed, no skips. Each part runs on the puzzle's three example boards. This ran with Swift 6.4.2 in a Linux VM on the Mac mini, not with Xcode.
- SwiftLint 0.65.1 with the repo's `.swiftlint.yml`: 0 violations in `Day09.swift`. A throwaway Python solver, not in the repo, matched the examples' repaired pictures tile for tile and found only one finished board for my input.

## Next time

- Signal I want to recognize: "deduce as much as you can" means keep a set of options per cell and shrink the sets until nothing changes. A rule about the whole board needs its own check, and a search once deduction stalls.
- Small variation to retry without the old code: repair the first six-by-six example by hand with the Part 1 rule alone, and mark which tiles it leaves open.
- Open question: is there a third deduction rule that would finish Part 2 without guessing? Not tried.

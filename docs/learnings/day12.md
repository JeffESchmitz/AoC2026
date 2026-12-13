# Day 12 · Unfathomable Workshop

[Solver](../../Sources/Day12.swift) · [Tests](../../Tests/Day12Tests.swift) · [Puzzle](https://adventofcode.com/2026/day/12)

## Context and status

- Day 12, solved on 2026-12-11. The last day has one puzzle. Its second star is for collecting all the others.
- Status: personal answer confirmed. The site accepted it, and all 24 stars are collected.

## What made the problem clearer

- Goal: the schematic names 36 types of room. Each has a layout of other rooms for recursive mode, and a small shape of walls and floor with one door per side for mundane mode. The workshop is one room, expanded eight times and then built, which makes a map trillions of tiles wide. Find the fewest steps from its left edge to its right edge.
- The clue that mattered: in every layout, only the middle door of each side leads through to another side. The other outer doors lead to dead ends. So a room filled with rooms is crossed just like a plain room, in through one middle door and out through another. Only the number of steps grows with its size.
- Representation: for every type of room, the steps between its four doors. One round takes those counts for all the rooms and works out the counts one size up, with a shortest-path search over the doorways of a single 19-by-19 layout. Nine rounds reach the full workshop, and the map is never built.
- Time/space costs: a round is 36 rooms with four searches each, over at most 1,444 doorways. The whole answer takes about 150 ms.

## A mistake or useful alternative

- The solver relies on the middle-door rule and doesn't check it. A throwaway script confirmed the rule for every layout in my input.

## Evidence

- `./test 12` (release): 3 tests in 1 suite passed, no skips. The puzzle's example runs with zero, one, two and eight expansions. This ran with Swift 6.4.2 in a Linux VM on the Mac mini, not with Xcode.
- SwiftLint 0.65.1 with the repo's `.swiftlint.yml`: 0 violations in `Day12.swift`. Throwaway Python scripts, not in the repo, walked the full map tile by tile for the example with up to two expansions and for my input with none, and searched my input room by room from every door on the left edge with one expansion. All of them matched the solver.

## Next time

- Signal I want to recognize: a map built from copies of itself, and far too big to build, means finding what one piece looks like from the outside and working that out one size at a time. Here a piece is four doors and the steps between them.
- Small variation to retry without the old code: for the example with no expansions, find the 40-step walk by hand on the 25-by-25 map.

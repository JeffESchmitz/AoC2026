# Day 10 · Icy Expanse

[Solver](../../Sources/Day10.swift) · [Tests](../../Tests/Day10Tests.swift) · [Puzzle](https://adventofcode.com/2026/day/10)

## Context and status

- Day 10, Parts 1 and 2, solved on 2026-12-10.
- Status: personal answers confirmed. The site accepted both.

## What made the problem clearer

- Goal: each region has robots, shelters and walls. Find the fewest instructions that put every robot on a shelter, and multiply the regions' counts. In Part 1 an instruction goes to one robot. In Part 2 every robot in the region hears every instruction and moves if it can.
- The clue that mattered: every robot is walled into a chamber of its own with one shelter. So Part 1 is each robot's shortest route, added up. Part 2 can't be split that way, because one list of instructions has to work for all the robots at once.
- Representation and invariant: a position is one tile number per robot. For every two robots, a table holds the fewest instructions that bring both home from any pair of tiles, built backward from "both home".
- Why the approach fits: the search always goes on from the position with the smallest total of instructions used plus an estimate of those still needed. The estimate is the worst pair of robots. The group can't finish sooner than any pair could, so the estimate never overshoots and the first time everyone is home is the minimum.
- Time/space costs: a pair table has one entry per pair of tiles. The largest region has far too many joint positions to list, and the guided search looks at a few hundred of them. Both parts take about 70 ms.

## A mistake or useful alternative

- A plain search over joint positions, with no estimate, works for the small regions and never finishes the one with twelve robots.
- The solver assumes robots never share a chamber, so they can't block each other. It checks that and gives no answer otherwise.

## Evidence

- `./test 10` (release): 6 tests in 1 suite passed, no skips. Each part runs on the example as a whole and on its three regions one at a time. This ran with Swift 6.4.2 in a Linux VM on the Mac mini, not with Xcode.
- SwiftLint 0.65.1 with the repo's `.swiftlint.yml`: 0 violations in `Day10.swift`. Throwaway Python scripts, not in the repo: a plain search confirmed three of my five regions, and searches guided by pairs and by triples of robots agreed on the other two.

## Next time

- Signal I want to recognize: several things moved by one shared sequence means searching over all their positions together. When that space is too big, guide the search with an estimate taken from smaller groups, as long as the estimate can never be too high.
- Small variation to retry without the old code: for the first example region, find by hand the shortest shared sequence that brings just its first two robots home.

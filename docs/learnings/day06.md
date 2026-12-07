# Day 06 · Obscured Airfield

[Solver](../../Sources/Day06.swift) · [Tests](../../Tests/Day06Tests.swift) · [Puzzle](https://adventofcode.com/2026/day/6)

## Context and status

- Day 6, Parts 1 and 2, solved on 2026-12-06.
- Status: personal answers confirmed. The site accepted both.

## What made the problem clearer

- Goal: the input says which lights are wired together, and they form a scrambled square grid. Part 1 wants the light in the middle. Part 2 pins three lights to coordinates and asks where another light lands.
- Representation: each light with the set of lights it touches. The four corners are the only lights with exactly two wires.
- Part 1: count the steps along wires from each corner. The middle light is the only one equally far from all four.
- Part 2: step counts from two neighboring corners give every light a column and a row. Try the eight orientations, slide the grid so one pin lands, and keep the orientation where the other pins land too.

## Evidence

- `./test 6` (release): 4 tests in 1 suite passed, no skips. This ran with Swift 6.4.2 in a Linux VM on the Mac mini, not with Xcode.
- SwiftLint 0.65.1 with the repo's `.swiftlint.yml`: 0 violations in `Day06.swift`. Throwaway Python scripts, not in the repo, gave the same answers.

## Next time

- Signal I want to recognize: a grid given only as connections can be rebuilt from step counts. Corners have two wires, and distances from two neighboring corners give coordinates. An unknown orientation is one of eight turns and flips.

# Day 08 · Word Pass

[Solver](../../Sources/Day08.swift) · [Tests](../../Tests/Day08Tests.swift) · [Puzzle](https://adventofcode.com/2026/day/8)

## Context and status

- Day 8, Parts 1 and 2, solved on 2026-12-07.
- Status: personal answers confirmed. The site accepted both.

## What made the problem clearer

- Goal: a seed string grows step by step. Step N appends, in reverse, the N letters that start at the Nth letter. The password is a slice of the grown string. Part 2 moves the start of the slice 100,000,000,000,000 letters further along.
- The clue that mattered: the string only grows by copying itself, so every letter past the seed came from an earlier position. A position can be traced back, copy by copy, until it lands in the seed. The string is never built.
- Representation: a position counted from 0. Step N adds N letters, so steps 1 through N add N(N+1)/2 letters, and that total says which step wrote a position. A letter `place` places into step N's copy came from position 2N-2-place.
- Time/space costs: each hop back takes a position down to roughly its square root, so even Part 2 needs only a handful of hops per letter. Nothing is stored beyond the seed.

## Evidence

- `./test 8` (release): 5 tests in 1 suite passed, no skips. One test checks every letter of the puzzle's 71-letter example string. This ran with Swift 6.4.2 in a Linux VM on the Mac mini, not with Xcode.
- SwiftLint 0.65.1 with the repo's `.swiftlint.yml`: 0 violations in `Day08.swift`. A throwaway Python script, not in the repo, built the string the slow way and matched the tracing across 2,000,000 letters.

## Next time

- Signal I want to recognize: a string that grows by copying parts of itself, plus a position far too large to build, means mapping the position back to where it was copied from. When step N adds N things, the totals are N(N+1)/2.
- Small variation to retry without the old code: for the seed `abcde`, work out by hand which seed letter the 20th letter of the grown string comes from.

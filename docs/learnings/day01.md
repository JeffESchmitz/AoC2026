# Day 01 · Dusty Shed

[Solver](../../Sources/Day01.swift) · [Tests](../../Tests/Day01Tests.swift) · [Puzzle](https://adventofcode.com/2026/day/1)

## Context and status

- Day 1, Parts 1 and 2, solved on 2026-12-01.
- Status: personal answers confirmed; both accepted.

## What made the problem clearer

- Goal: count ID occurrences (one per line), rank IDs by frequency, and multiply three IDs—not their counts.
- Representation: `idsByFrequency` holds each unique ID once, sorted least to most frequent; Part 1 takes the last three, Part 2 the first three.
- Shared ranking: ranking once in `init` avoids recounting across parts and handles both "most" and "least" from one ordering.
- Complexity: O(n) time to count n lines, O(k log k) time to sort k unique IDs, and O(k) space.

## A mistake or useful alternative

- Initial assumption: expected a "map, filter, reduce" flow with `.sorted` acting as a filter before mapping.
- Why it differed: `.sorted` only reorders; `.prefix(3)` and `.suffix(3)` filter, and must run before `.map(\.key)` discards the counts.
- Rule of thumb: per-item filters fit "map, filter, reduce"; top-N selection compares items against one another, requiring a sort or heap first.

Evolution across three equivalent shapes:

1. Loop populating `[Int: Int]`, sorted by `($0.value, $0.key)`.
2. `reduce(into:)` for counts, moving ranking into `init`.
3. `Dictionary(grouping:by:)` paired with a `Comparable` `Tally` struct (`id`, `count`), enabling `.sorted()` with named fields.

The `Tally` struct adds ~9 lines for a 4-line pipeline and keeps ordering rules in one named place.

## Ties

Tie-breaking by ID is arbitrary (not specified by the puzzle) for determinism. The personal input has no boundary tie between the 3rd and 4th IDs at either end, and ties among the 3 selected IDs do not affect multiplication.

## Evidence

- `./test 1`: 4 tests passed in release mode with 0 skips (examples and personal inputs for both parts).
- `./lint`: 0 violations across 27 files.
- Timings (`./run 1`, release, single run, non-benchmark): 0.018 ms (Part 1) and 0.001 ms (Part 2) after moving ranking into `init` (which excludes count/sort time), compared with ~0.1 ms and ~0.06 ms earlier when ranking ran per part—not directly comparable.

## Next time

- Pattern signal: "most/least common" means count then rank; "top N" needs sorting or selection before extracting values.
- Practice variation: track the top three IDs in a single pass without full sorting; see Exercise 2 in [practice sessions](../practice.md) on distinct IDs vs. counts.
- Open question: does `Dictionary(grouping:by:)` cost noticeably more than `reduce(into:)` on large inputs by allocating arrays just to read `.count`? Not measured.

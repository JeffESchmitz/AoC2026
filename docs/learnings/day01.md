# Day 01 · Dusty Shed

[Solver](../../Sources/Day01.swift) · [Tests](../../Tests/Day01Tests.swift) · [Puzzle](https://adventofcode.com/2026/day/1)

## Context and status

- Day 1, Parts 1 and 2, solved on 2026-12-01.
- Status: personal answers confirmed. The site accepted both.
- Help used: implementation. I had about four minutes, so I asked for the code directly ("just show me") for both parts. The cleanup afterwards was a conversation: I asked for a more idiomatic version, then for a named type, then about formatting.

## What made the problem clearer

- Goal and the clue that mattered: the input is one ID per line. "The three most common IDs" means count how often each ID appears, then rank the IDs by that count. The answer is the product of three IDs, not of their counts.
- Representation and invariant: `idsByFrequency` is every distinct ID exactly once, ordered from least to most common. Part 1 multiplies the last three and Part 2 the first three.
- Why the approach fits: Part 2 only flips "most" to "least", so one ranking serves both parts. Ranking once in `init` means neither part recounts.
- Time/space costs: counting is O(n) for n lines. Sorting is O(k log k) for k distinct IDs. Space is O(k).

## A mistake or useful alternative

- What I assumed: I read the pipeline as "map, filter, reduce" with `.sorted` playing the filter, and wondered why the filter came before the map.
- What challenged it: `.sorted` only reorders. `.prefix(3)` and `.suffix(3)` are the steps that discard elements. And the selection depends on the counts, which `.map(\.key)` throws away, so selecting has to happen before mapping to IDs.
- What changed and why: "map, filter, reduce" is the usual order only when the filter can judge each element on its own. A "top N" choice compares elements with each other, so it needs a sort (or a heap) first.

The code went through three shapes, all with the same answers:

1. A `for` loop filling a `[Int: Int]`, then a sort on `($0.value, $0.key)`.
2. `reduce(into:)` for the counts, with the ranking moved into `init`.
3. `Dictionary(grouping:by:)` plus a small `Tally` struct that is `Comparable`, so the sort is a bare `.sorted()` and the fields are named `id` and `count` instead of `$0.key` and `$0.value`.

The `Tally` type costs about nine lines for a four-line pipeline. I kept it because the ordering rule now lives in one named place.

## Ties

The puzzle doesn't say what happens when two IDs are equally common. The solver breaks ties by ID so the result is deterministic, but that is my choice, not a rule from the puzzle.

I checked my input: there is no tie between the third and fourth ID at either end, so the tie-break never decides which IDs are selected. A tie among the three selected IDs wouldn't matter anyway, because multiplication doesn't care about order.

## Evidence

- `./test 1`: 4 tests in 1 suite passed in release mode, both examples and both personal-input answers. No skips.
- `./lint`: 0 violations in 27 files.
- The site accepted both answers.
- Timings: `./run 1` printed 0.018 ms for Part 1 and 0.001 ms for Part 2 on one release run. These are not a benchmark. The runner times `part1()` and `part2()` only, so once the ranking moved into `init` the printed times stopped covering the counting and sorting. An earlier version that ranked inside each part printed about 0.1 ms and 0.06 ms, and the two sets of numbers are not comparable.

## Next time

- Signal I want to recognize: "most common" or "least common" means count first, then rank. "Top N" means a sort before the select.
- Small variation to retry without the old code: find the three most common IDs without sorting all of them, by keeping only the best three seen so far. Exercise 2 in [practice sessions](../practice.md) covers the distinct-versus-counts distinction on a toy list.
- Open question: is `Dictionary(grouping:by:)` measurably slower than counting with `reduce(into:)` on a large input? It builds an array per ID just to take its `count`. Not measured.

# Day 03 · Foggy Forest

[Solver](../../Sources/Day03.swift) · [Tests](../../Tests/Day03Tests.swift) · [Puzzle](https://adventofcode.com/2026/day/3)

## Context and status

- Day 3, Parts 1 and 2, solved on 2026-12-03.
- Status: personal answers confirmed. The site accepted both.

## What made the problem clearer

- Goal: count every set of four trees at the corners of a square—upright (grid-aligned) in Part 1, and at any rotation in Part 2.
- Representation: trees stored in a `Set<Point>` parsed via `Grid<Bool>`, avoiding bounds checks for ground or off-map cells.
- Square geometry: two trees define `side = next - corner`; rotating by 90 degrees (`side.rotated(by: 90)`) gives `turn` and corners `corner + turn` and `next + turn`. Example: `(1, 0)` to `(3, 1)` gives `side = (2, 1)`, `turn = (-1, 2)`, and corners `(0, 2)` and `(2, 3)`.
- Deduplication: the four 90-degree turns of a side land in four quadrants; filtering to `x` greater than 0 and `y` greater than or equal to 0 counts each square once. In the example, `(2, 1)` qualifies while `(-1, 2)`, `(-2, -1)`, and `(1, -2)` do not.
- Unified search: an upright square's top side has `y` equal to 0, so Part 1 (`y` equal to 0) and Part 2 (`y` greater than or equal to 0) share `squares(countingSide:)`.
- Complexity: O(T²) pairs for T trees, with constant-time arithmetic and up to two set lookups per pair; O(T) space. Under 2,000 trees means under 4 million pairs.


## A mistake or useful alternative

- Initial approach: Part 1 stepped from each tree along axis-aligned side lengths fitting within map bounds in O(T·W) time for width W.
- Why it stalled: axis-step loops cannot name tilted sides directly in Part 2.
- Shift and trade-off: switching to tree pairs and unifying both parts via side filters removed bounds checks and duplicated logic, while increasing Part 1 from ~3 ms to ~33 ms—negligible here.
- Alternative deduplication: keeping all valid 90-degree turns and dividing by 4 requires excluding zero-length self-pairs, where four identical points pass corner checks. The `x` greater than 0 filter rules that out automatically.

## Evidence

- `./test 3` (release): 4 tests passed with 0 skips (parameterized tests for 8 upright and 9 rotated examples, plus 2 input tests). Ran with Swift 6.4.2 in a Linux VM on the Mac mini using a no-op replacement for the dependency's SwiftLint build plugin.
- SwiftLint 0.65.1: 0 violations across `Day03.swift` and `Day03Tests.swift` under `.swiftlint.yml` in a Linux container (not via `./lint` on macOS).
- Cross-checks (throwaway Python scripts, not committed): Part 1 matched a full grid/side-length brute force; Part 2 matched a four-tree brute force (equal sides and diagonals) on examples and agreed with Swift on the personal input.
- Unlisted example count: Part 1's five-square example has 6 rotated squares (5 upright plus 1 tilted through edge midpoints), verified by brute force and hand check.
- Timings (`./run 3`, release, Linux VM, non-benchmark): Part 1 / Part 2 were 3.4 ms / 58.7 ms before refactoring, and ~33 ms / ~51 ms (within 1 ms across three runs) after.

## Next time

- Signal I want to recognize: "at any rotation" means treat points as vectors. A pair of points gives one side, and a quarter turn gives the rest. When a search finds the same shape several times, keep one canonical side or divide by the count, and watch for degenerate cases like a zero-length side. Also check whether Part 1 is just a filter on Part 2's search.
- Small variation to retry without the old code: count right isosceles triangles whose right angle is at a tree, at any rotation. It is the same pair-plus-quarter-turn idea with one corner fewer. Work out how many times each triangle gets found before writing the count.
- Open question: could Part 2 avoid generating the three-quarters of pairs that the side filter rejects, for example by sorting the trees first? Not tried.

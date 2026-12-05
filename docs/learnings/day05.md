# Day 05 · Rhythmic Factory

[Solver](../../Sources/Day05.swift) · [Tests](../../Tests/Day05Tests.swift) · [Puzzle](https://adventofcode.com/2026/day/5)

## Context and status

- Day 5, Parts 1 and 2, solved on 2026-12-04.
- Status: personal answers confirmed. The site accepted both.
- Help used: implementation. I skipped coach mode and asked Claude to solve both parts directly. I did not work this one out myself, so the retry below matters.

## What made the problem clearer

- Goal: a screen starts at 0 and each button turns the number into another one. Part 1 wants the sum of every distinct number reachable in at most three presses. Part 2 allows any number of presses on a screen that shows at most four digits.
- Representation and invariant: the screen is an `Int`, and each button is a case of a `Button` enum that reads its own label and has `pressed(on:)`. `reached` holds every number found so far, and `newest` holds only the ones found in the latest round.
- Why the approach fits: each round presses every button on `newest` and keeps what isn't in `reached` yet. Three rounds answer Part 1. Part 2 runs until a round finds nothing new, which must happen because only 10,000 numbers fit on the screen.
- The four-digit rule: a press that would show more than four digits does nothing. That leaves a number already reached, so the code just drops results above 9999.
- Time/space costs: at most 10,000 numbers, each pressed once per button. Space is the set of reached numbers.

## A mistake or useful alternative

- Digits versus numbers: append, replace, octal and backspace work on the digits, so they go through a string and back. An empty screen after a backspace reads as 0, and so do leading zeros after a replace.
- Not handled: a `[/0]` button would crash on the division. My input has none.

## Evidence

- `./test 5` (release): 4 tests in 1 suite passed, the puzzle's example and the personal input for each part. No skips. This ran with Swift 6.4.2 in a Linux VM on the Mac mini, not with Xcode.
- SwiftLint 0.65.1 with the repo's `.swiftlint.yml`: 0 violations in `Day05.swift`, and 0 in `Day05Tests.swift` under the same rules. Run in a Linux container, not as `./lint` on the Mac.
- The site accepted both answers.
- Cross-checks: throwaway Python scripts, not in the repo, gave the same answers for both parts and both examples. The Part 2 script searched depth-first, a different order from the Swift code.
- Timings: one `./run 5`, release, in the same Linux VM, printed about 0.08 ms for Part 1 and about 9 ms for Part 2. Not a benchmark.

## Next time

- Signal I want to recognize: "every number reachable" means a search over states with a set of what has been seen. A limit on presses is a number of rounds. No limit means run until a round finds nothing new. A move that "does nothing" can be dropped.
- Small variation to retry without the old code: find the fewest presses needed to show one chosen number, and say what has to be stored besides the set.
- Open question: none yet.

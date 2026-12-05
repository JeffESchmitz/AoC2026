# Day 04 · Perilous Pier

[Solver](../../Sources/Day04.swift) · [Tests](../../Tests/Day04Tests.swift) · [Puzzle](https://adventofcode.com/2026/day/4)

## Context and status

- Day 4, Parts 1 and 2, solved on 2026-12-04.
- Status: personal answers confirmed. The site accepted both.
- Help used: implementation. I started by working through the problem step by step and stalled at the second step, Shape: I couldn't say what an instruction list was or how the printer turns a short list into a long barcode. It took more than an hour and several pictures before it clicked. A brute-force pass, a faster check, and a refactor were drafted and I read each one. Plain-language explanations and mapping the algebra onto the code also helped.

## What made the problem clearer

- Goal: for each barcode, the length of the shortest instruction list that prints it. Part 1 adds those lengths up. Part 2 removes the line breaks, so the whole document is one barcode, and asks the same question once.
- Four things I had mixed up:
  - The list is what I pay for. The printout is as long as the barcode, because the printer repeats the list until the barcode is full and cuts off the rest.
  - `?` is a spot that accepts any color, so only the readable spots can go wrong. I had read it as damage to work around.
  - I don't pick a color for each `?`. The list decides every spot, and a `?` takes whatever lands on it.
  - The six colors are the palette. They say nothing about how long a barcode or a list is.
- What finally worked was algebra. Call the list's instructions A, B, C and so on, and write down which one prints each spot. Every readable spot is then an equation. For the made-up barcode `?gb` and a list of 2, the printer prints `A B A`, so `B = g` and `A = b`, and the list is `bg`. For a list of 1 it prints `A A A`, so `A = g` and `A = b`. That is a contradiction, so no list of 1 exists.
- Representation and invariant: the unknown that prints spot `i` is number `i % length`. `colorOfUnknown[k]` holds the one color that every readable spot printed by unknown `k` has asked for so far, or `nil` if none has. A length fails the moment a spot asks for a different color.
- Why checking is enough: if no unknown is asked for two colors, a list exists. Give each unknown the color it was asked for and any color to the rest. So the code never builds the list. It only needs the smallest length without a contradiction.
- Time/space costs: one check is O(n) for n spots. Trying lengths 1, 2, 3 and so on is O(n²) at worst for one barcode. Part 2's barcode has about 20,000 spots and its answer is under 2,000, so that is under 40 million steps. Space is O(n).

## A mistake or useful alternative

- First working code: brute force. Build every possible list of length 1, then 2, and so on, print each one, and stop at the first printout that fits. It gave the right Part 1 answer in about 3 seconds, because my barcodes are at most 8 spots long. Each extra instruction means 6 times as many lists, so it could never do Part 2: the puzzle's own Part 2 example needs a list of 16, which is about 2.8 trillion lists.
- What changed and why: the brute force made "a list fits" precise, and that was the step I had been missing. The algebra check answers the same question without printing anything. Part 1 dropped to under a millisecond, and Part 2 only needed the lines joined.
- A wrong generalization: while tracing a three-spot barcode I said its `?` "can only be" one color. In `?gb` that is true for a list of 2, where the `?` shares an unknown with the readable `b`. It isn't true in general. A `?` whose unknown has no readable spot can be any color.
- A crash found in review: the version I first committed searched lengths `1...count`, and for an empty barcode `1...0` is not a valid range. `Day04(input: "")` stopped with "Range requires lowerBound <= upperBound". The runner passes an empty string when a day's input is missing, and a blank line leads to the same range. An empty barcode now needs 0 instructions.
- The refactor: the two static helpers that took a barcode became members of a private `Barcode` struct, `fewestInstructions` and `canBePrinted(byListOfLength:)`. A `switch` spells out the three cases for a readable spot: a new equation, the same equation again, or a contradiction. The search tries only lengths shorter than the barcode, so the fallback to the full length is a real case and not dead code.

## How I want the code to read

I settled on these while reviewing the first four days. Clarity comes before conciseness.

- One call per line in a method chain, starting from the value.
- A closure that names its parameters gets its body on its own lines, and each condition in it gets a name. `.swiftlint.yml` now warns on a one-line closure body. It can't check the names.
- Behavior belongs on a type. `barcode.fewestInstructions` reads better than a static helper that takes the barcode.
- Use the AoCTools helper when one fits: `lines`, `sum()` and `product()` so far.
- Naming a value is free at run time, but computing it early may not be. In Day 3, naming both corner checks means the second lookup always runs, and Part 2 went from about 51 ms to about 60 ms. I kept the names.

## Evidence

- `./test 4` (release): 5 tests in 1 suite passed. One test takes the puzzle's six Part 1 examples as arguments, one checks their total, one checks the Part 2 example, and two use the personal input. No skips. This ran with Swift 6.4.2 in a Linux VM on the Mac mini, not with Xcode, in a throwaway copy of the repo where the dependency's SwiftLint build plugin (which can't start on that VM) was replaced with a no-op.
- SwiftLint 0.65.1 with the repo's `.swiftlint.yml`: 0 violations in 27 source files. Run in a Linux container, not as `./lint` on the Mac.
- The site accepted both answers.
- Cross-checks: the brute force and the algebra check gave the same Part 1 answer in Swift, and a throwaway Python script that tried every possible list agreed. For Part 2, a throwaway Python script that collected the readable colors for each unknown gave the same answer as the Swift code. Neither script is in the repo.
- Edge cases, in throwaway tests that are not in the repo: no input gives 0 for both parts, blank lines change nothing, and a one-spot barcode needs 1 whether or not it is readable.
- Timings: `./run 4`, release, in the same Linux VM. The brute force printed about 2.9 s for Part 1 on one run. The algebra version printed about 0.6 ms for Part 1 and 11 to 13 ms for Part 2 on three runs, both before and after the refactor. These are not a benchmark, and not measured on macOS.

## Next time

- Signal I want to recognize: "repeats until it is long enough" means spots a list-length apart must agree, which is `i % length`, the ring arithmetic from Day 2. When the thing to find is a pattern, name its parts as unknowns, let the known values write equations, and look for a contradiction. Checking that an answer exists can be much cheaper than building it.
- When the puzzle won't come into focus: run the machine forward on a tiny case before asking the question backward, and write the brute force first. "Try every candidate, smallest first" forces a precise meaning for "works".
- Small variation to retry without the old code: suppose the printer could not cut the list off, so the list must repeat a whole number of times. Which lengths are worth trying for a barcode of 12 spots, and what changes in the check? Exercise 5 in [practice sessions](../practice.md) fits the `1...0` crash: explain the legal lengths for an empty barcode and a one-spot barcode before running anything.
- Open question: Part 2 tries every length in turn, which is O(n²) at worst. Is there a way to rule out many lengths at once? Not tried.
- Open question: Part 2 tries every length in turn, which is O(n²) at worst. Is there a way to rule out many lengths at once? Not tried.

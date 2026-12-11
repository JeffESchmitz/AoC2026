# 🎄 Advent of Code 2026

[![SwiftLint](https://github.com/JeffESchmitz/AoC2026/actions/workflows/lint.yml/badge.svg)](https://github.com/JeffESchmitz/AoC2026/actions/workflows/lint.yml)
![Swift 6.2+](https://img.shields.io/badge/Swift-6.2%2B-F05138?logo=swift&logoColor=white)
![macOS 26+](https://img.shields.io/badge/macOS-26%2B-000000?logo=apple&logoColor=white)

<p align="center">
  <img src="assets/banner.svg" alt="ASCII art: a steam locomotive pulls a Christmas carriage along an old rail line under a starry sky, Advent of Code 2026" width="700">
</p>

My [AoC 2026](https://adventofcode.com/2026) solutions in Swift. Storms have grounded the North Pole's planes, so the Elves dust off a forgotten Christmas train and send you along an old rail network to bring back supplies by December 12.

This repo was generated from gereon's [AoCTemplate](https://codeberg.org/gereon/AoCTemplate), with minor modifications to fit my working style (see [Changes from the template](#-changes-from-the-template)).

## ⭐ 2026 Progress

```
██████████░░░░░░░░░░░░░░░  Stars (20/50)
```

| Day | Title | Stars | Key Technique | Notes |
|----:|-------|:-----:|---------------|:-----:|
| [1](Sources/Day01.swift) | [Dusty Shed](https://adventofcode.com/2026/day/1) | ⭐⭐ | Frequency count, sort, take three from either end | [Notes](docs/learnings/day01.md) |
| [2](Sources/Day02.swift) | [Fulminating Farmland](https://adventofcode.com/2026/day/2) | ⭐⭐ | Modular hop distance; greedy pick from color counts | [Notes](docs/learnings/day02.md) |
| [3](Sources/Day03.swift) | [Foggy Forest](https://adventofcode.com/2026/day/3) | ⭐⭐ | Tree pairs as square sides; a quarter turn finds the other corners | [Notes](docs/learnings/day03.md) |
| [4](Sources/Day04.swift) | [Perilous Pier](https://adventofcode.com/2026/day/4) | ⭐⭐ | Instruction list as unknowns; smallest length with no contradiction | [Notes](docs/learnings/day04.md) |
| [5](Sources/Day05.swift) | [Rhythmic Factory](https://adventofcode.com/2026/day/5) | ⭐⭐ | Buttons as an enum; search outward from 0 with a set of seen values | [Notes](docs/learnings/day05.md) |
| [6](Sources/Day06.swift) | [Obscured Airfield](https://adventofcode.com/2026/day/6) | ⭐⭐ | Rebuild a scrambled grid from step counts; try the eight orientations | [Notes](docs/learnings/day06.md) |
| [7](Sources/Day07.swift) | [Lava Flows](https://adventofcode.com/2026/day/7) | ⭐⭐ | Every line as an equation; solve them together with exact fractions | [Notes](docs/learnings/day07.md) |
| [8](Sources/Day08.swift) | [Word Pass](https://adventofcode.com/2026/day/8) | ⭐⭐ | Trace a position back through the copies; never build the string | [Notes](docs/learnings/day08.md) |
| [9](Sources/Day09.swift) | [Peaceful Parlor](https://adventofcode.com/2026/day/9) | ⭐⭐ | Shrink each tile's possible shapes; forbid early loops, then search | [Notes](docs/learnings/day09.md) |
| [10](Sources/Day10.swift) | [Icy Expanse](https://adventofcode.com/2026/day/10) | ⭐⭐ | Search all the robots' positions at once, guided by pairs of robots | [Notes](docs/learnings/day10.md) |
| [11](Sources/Day11.swift) | [Day 11](https://adventofcode.com/2026/day/11) | | | |
| [12](Sources/Day12.swift) | [Day 12](https://adventofcode.com/2026/day/12) | | | |
| [13](Sources/Day13.swift) | [Day 13](https://adventofcode.com/2026/day/13) | | | |
| [14](Sources/Day14.swift) | [Day 14](https://adventofcode.com/2026/day/14) | | | |
| [15](Sources/Day15.swift) | [Day 15](https://adventofcode.com/2026/day/15) | | | |
| [16](Sources/Day16.swift) | [Day 16](https://adventofcode.com/2026/day/16) | | | |
| [17](Sources/Day17.swift) | [Day 17](https://adventofcode.com/2026/day/17) | | | |
| [18](Sources/Day18.swift) | [Day 18](https://adventofcode.com/2026/day/18) | | | |
| [19](Sources/Day19.swift) | [Day 19](https://adventofcode.com/2026/day/19) | | | |
| [20](Sources/Day20.swift) | [Day 20](https://adventofcode.com/2026/day/20) | | | |
| [21](Sources/Day21.swift) | [Day 21](https://adventofcode.com/2026/day/21) | | | |
| [22](Sources/Day22.swift) | [Day 22](https://adventofcode.com/2026/day/22) | | | |
| [23](Sources/Day23.swift) | [Day 23](https://adventofcode.com/2026/day/23) | | | |
| [24](Sources/Day24.swift) | [Day 24](https://adventofcode.com/2026/day/24) | | | |
| [25](Sources/Day25.swift) | [Day 25](https://adventofcode.com/2026/day/25) | | | |

**Total: 4/50 stars** ⭐ 🎄

## 📚 Problem-solving toolkit

Start with the [quick start](QUICKSTART.md) for commands or the [learning and coaching guide](docs/README.md) to choose a reference. Bring lessons from earlier years into each new puzzle:

- [Coach mode](docs/coach.md): the default understand, identify, pseudocode, code, and reflect loop.
- [Problem-solving guide](docs/problem-solving.md): eight questions, algorithm choices, and Swift pitfalls.
- [Puzzle teacher](docs/puzzle-teacher.md): hints and guided discovery, with direct help when requested.
- [Reusable prompts](docs/prompts.md): understanding, debugging, implementation, and reflection.
- [AoCTools cheatsheet](docs/aoctools-cheatsheet.md): utilities checked against the resolved AoCTools dependency.
- [Daily checklist](docs/daily-checklist.md): this repository's commands and test behavior.
- [Practice sessions](docs/practice.md): short exercises and variations to build independent recall.
- [Debugging guide](docs/debugging.md): small counterexamples, traces, and fair performance comparisons.

The [2026 learning log](docs/learnings/README.md) collects reusable patterns, Swift techniques, and testing lessons from this year's puzzles.

## 🧝 Daily workflow

| Command | What it does |
|---|---|
| `./input.sh X` | Downloads day X's puzzle input (needs your session cookie in `.aoc-session`) |
| `./run X` | Runs day X in release mode (`./run all` runs every day) |
| `./test X` | Runs day X's tests (`./test` runs them all) |
| `./lint` | Checks the code with SwiftLint (`./lint --fix` autocorrects) |

For each puzzle:

1. `./input.sh X` to fetch the input.
2. Paste the puzzle's example into `testInput` in `Tests/DayXTests.swift`.
3. Solve in `Sources/DayX.swift`: parse in `init(input:)`, answer in `part1()` and `part2()`.
4. Replace the `nil` expected answers in the tests as you confirm them.
5. `./run X` for the real answers, then `./lint` before committing.

## 🔔 How the tests work

Tests never pass by accident:

- **No data, no test.** The example tests are skipped until `testInput` is filled in, and the solution tests are skipped until `./input.sh` has downloaded that day's input.
- **No expected answer, no pass.** Expected answers start as `nil`. Until you fill one in, its test fails and reports the answer your code computed, e.g. `No expected answer yet. Computed: 142`.

## 🎁 Project layout

Everything compiles into a single macOS command-line binary that runs from Xcode or Terminal.

- `Sources/DayX.swift`: the solution for day X
- `Sources/Inputs/DayX+Input.swift`: the puzzle input, created by `input.sh` and not committed, for [legal reasons](https://www.reddit.com/r/adventofcode/wiki/faqs/copyright/inputs)
- `Tests/DayXTests.swift`: the tests for day X
- `Sources/AoC.swift`: the `main()` function, which runs one or all puzzles and prints the solutions and elapsed time

The code relies on gereon's [AoCTools](https://codeberg.org/gereon/AoCTools) package, a collection of utility functions for things frequently used in AoC, such as 2D and 3D points, [hexagonal grids](https://www.redblobgames.com/grids/hexagons/), an [A\* pathfinder](https://en.wikipedia.org/wiki/A*_search_algorithm) and more.

## 🛷 Running

**Xcode:** open the package with `xed .`. `Cmd-R` runs the current day's puzzle during December, or all days in other months (change `defaultDay` in `AoC.swift` to override). `Cmd-U` runs the tests.

**Terminal:** `swift run AdventOfCode X` runs day X (1–25 or `all`), and `swift test --filter AoCTests.Day02Tests` runs one day's tests. The `./run` and `./test` scripts wrap these.

## 🦌 Setup

- macOS 26 or later, with Xcode selected as the developer directory (`sudo xcode-select -s /Applications/Xcode.app/Contents/Developer`, adjusted to your Xcode). SwiftLint and the AoCTools build need Xcode's tools, not just the Command Line Tools.
- SwiftLint for `./lint`: `brew install swiftlint`.
- Your adventofcode.com session cookie in `.aoc-session` for `input.sh` ([how to find it](https://www.reddit.com/r/adventofcode/comments/a2vonl/how_to_download_inputs_with_a_script/)). The file is gitignored.
- Run `./setup` once in each clone. It turns on the git hooks that block any commit or push containing puzzle input or `.aoc-session`. See the [hooks README](.githooks/README.md).

## 🎅 Changes from the template

- **SwiftLint runs as a command, not a build plugin.** `./lint` checks the code locally and a GitHub Action checks every push, so the project's own build doesn't depend on SwiftLint.
- **Honest tests.** Tests skip until their data exists, and expected answers start as `nil` instead of `0`, so placeholder code can't pass.
- **Safer input downloads.** `input.sh` validates the day, only defaults to today in December, and leaves existing input untouched when a download fails. It identifies itself with this repo's URL.
- **Dependencies.** AoCTools comes from Codeberg, pinned to 0.1.x, which needs macOS 26. `Package.resolved` isn't committed.
- **All 25 days** are generated. Since 2025, Advent of Code [runs 12 days](https://adventofcode.com/2026/about), ending mid-December; unused days simply stay empty.
- **Shared helper.** `fastIntegers()`, a faster regex-free alternative to AoCTools' `integers()`, is included; see [AoCTools changes](docs/aoctools-changes.md).

## 📜 License

The template code is MIT licensed by Gereon Steffens; see [LICENSE.md](LICENSE.md).

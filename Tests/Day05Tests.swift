//
// Advent of Code 2026 Day 5 Tests
//

import Testing
@testable import AdventOfCode

// The puzzle's public example. In at most three presses these six buttons reach 22
// numbers that add up to 4268. With any number of presses on a four-digit screen, the
// reachable numbers add up to 35332647.
private let exampleButtons = "[9] [*9] [/2] [1->9] [oct] [bksp]"

// The solution tests are skipped until `./input.sh 5` has downloaded the puzzle
// input.
@Suite("Day 5 Tests")
struct Day05Tests {
    @Test("Day 5 Part 1", .tags(.testInput))
    func testDay05_part1() async {
        await expectAnswer(Day05(input: exampleButtons).part1(), 4268)
    }

    @Test("Day 5 Part 1 Solution", .enabled(if: !Day05.input.isEmpty, "no puzzle input yet"))
    func testDay05_part1_solution() async {
        await expectAnswer(Day05(input: Day05.input).part1(), 22118)
    }

    @Test("Day 5 Part 2", .tags(.testInput))
    func testDay05_part2() async {
        await expectAnswer(Day05(input: exampleButtons).part2(), 35_332_647)
    }

    @Test("Day 5 Part 2 Solution", .enabled(if: !Day05.input.isEmpty, "no puzzle input yet"))
    func testDay05_part2_solution() async {
        await expectAnswer(Day05(input: Day05.input).part2(), 43_595_896)
    }
}

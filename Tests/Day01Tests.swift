//
// Advent of Code 2026 Day 1 Tests
//

import Testing
@testable import AdventOfCode

// Paste the example input from the puzzle description here.
fileprivate let testInput = """
57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76
"""

// The example tests are skipped until `testInput` is filled in, and the solution
// tests until `./input.sh 1` has downloaded the puzzle input.
// Replace each `nil` with the expected answer. Until then the test fails and
// reports the answer your code computed.
@Suite("Day 1 Tests")
struct Day01Tests {
    @Test("Day 1 Part 1", .tags(.testInput), .enabled(if: !testInput.isEmpty, "no example input yet"))
    func testDay01_part1() async {
        let day = Day01(input: testInput)
        await expectAnswer(day.part1(), 186276)
    }

    @Test("Day 1 Part 1 Solution", .enabled(if: !Day01.input.isEmpty, "no puzzle input yet"))
    func testDay01_part1_solution() async {
        let day = Day01(input: Day01.input)
        await expectAnswer(day.part1(), 84238448)
    }

    @Test("Day 1 Part 2", .tags(.testInput), .enabled(if: !testInput.isEmpty, "no example input yet"))
    func testDay01_part2() async {
        let day = Day01(input: testInput)
        await expectAnswer(day.part2(), 193050)
    }

    @Test("Day 1 Part 2 Solution", .enabled(if: !Day01.input.isEmpty, "no puzzle input yet"))
    func testDay01_part2_solution() async {
        let day = Day01(input: Day01.input)
        await expectAnswer(day.part2(), 388672872)
    }
}

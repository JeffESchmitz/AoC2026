//
// Advent of Code 2026 Day 2 Tests
//

import Testing
@testable import AdventOfCode

// Paste the example input from the puzzle description here.
fileprivate let testInput = """
obbvb
"""

// The example tests are skipped until `testInput` is filled in, and the solution
// tests until `./input.sh 2` has downloaded the puzzle input.
// Replace each `nil` with the expected answer. Until then the test fails and
// reports the answer your code computed.
@Suite("Day 2 Tests")
struct Day02Tests {
    @Test("Day 2 Part 1", .tags(.testInput), .enabled(if: !testInput.isEmpty, "no example input yet"))
    func testDay02_part1() async {
        let day = Day02(input: testInput)
        await expectAnswer(day.part1(), 16)
    }

    // The puzzle's shorter examples: a full lap for the starting color,
    // one step at a time, and five steps on every hop.
    @Test("Day 2 Part 1 short examples", .tags(.testInput), arguments: [
        ("roygbv", 11),
        ("vbgyor", 30),
        ("vvvvvv", 35)
    ])
    func testDay02_part1_examples(program: String, distance: Int) async {
        await expectAnswer(Day02(input: program).part1(), distance)
    }

    @Test("Day 2 Part 1 Solution", .enabled(if: !Day02.input.isEmpty, "no puzzle input yet"))
    func testDay02_part1_solution() async {
        let day = Day02(input: Day02.input)
        await expectAnswer(day.part1(), 3341)
    }

    // Part 2 has its own examples. The walkthrough rearranges rybryb into rrbbyy.
    @Test("Day 2 Part 2", .tags(.testInput))
    func testDay02_part2() async {
        let day = Day02(input: "rybryb")
        await expectAnswer(day.part2(), 32)
    }

    @Test("Day 2 Part 2 short examples", .tags(.testInput), arguments: [
        ("vrvbvg", 33),
        ("groovyyoyo", 55),
        ("roygbvroygbvroygbv", 103)
    ])
    func testDay02_part2_examples(program: String, distance: Int) async {
        await expectAnswer(Day02(input: program).part2(), distance)
    }

    @Test("Day 2 Part 2 Solution", .enabled(if: !Day02.input.isEmpty, "no puzzle input yet"))
    func testDay02_part2_solution() async {
        let day = Day02(input: Day02.input)
        await expectAnswer(day.part2(), 5497)
    }
}

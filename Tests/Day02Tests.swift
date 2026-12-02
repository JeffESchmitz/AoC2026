//
// Advent of Code 2026 Day 2 Tests
//

import Testing
@testable import AdventOfCode

// The example tests use the puzzle's public examples. The solution tests are
// skipped until `./input.sh 2` has downloaded the puzzle input.
@Suite("Day 2 Tests")
struct Day02Tests {
    // The walkthrough, a full lap for the starting color, five steps on every hop,
    // and the same color six times.
    @Test("Day 2 Part 1", .tags(.testInput), arguments: [
        ("obbvb", 16), ("roygbv", 11), ("vbgyor", 30), ("vvvvvv", 35)
    ])
    func testDay02_part1(program: String, distance: Int) async {
        await expectAnswer(Day02(input: program).part1(), distance)
    }

    @Test("Day 2 Part 1 Solution", .enabled(if: !Day02.input.isEmpty, "no puzzle input yet"))
    func testDay02_part1_solution() async {
        await expectAnswer(Day02(input: Day02.input).part1(), 3341)
    }

    // The walkthrough rearranges rybryb into rrbbyy, and vrvbvg into rvvvbg.
    @Test("Day 2 Part 2", .tags(.testInput), arguments: [
        ("rybryb", 32), ("vrvbvg", 33), ("groovyyoyo", 55), ("roygbvroygbvroygbv", 103)
    ])
    func testDay02_part2(program: String, distance: Int) async {
        await expectAnswer(Day02(input: program).part2(), distance)
    }

    @Test("Day 2 Part 2 Solution", .enabled(if: !Day02.input.isEmpty, "no puzzle input yet"))
    func testDay02_part2_solution() async {
        await expectAnswer(Day02(input: Day02.input).part2(), 5497)
    }
}

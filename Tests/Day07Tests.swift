//
// Advent of Code 2026 Day 7 Tests
//

import Testing
@testable import AdventOfCode

// The puzzle's public example. Following the instructions puts the SHOVEL at 10185,13797.
private let exampleInstructions = """
A is at 10606,13707
B is +17,-161 from A
C is -91,+60 from D
E is at 10379,13888
G is +0,-0 from H
SHOVEL is between F and C
F is at 9960,13817
D is between E and B
"""

// The solution tests are skipped until `./input.sh 7` has downloaded the puzzle
// input.
@Suite("Day 7 Tests")
struct Day07Tests {
    @Test("Day 7 Part 1", .tags(.testInput))
    func testDay07_part1() async {
        await expectAnswer(Day07(input: exampleInstructions).part1(), "10185,13797")
    }

    @Test("Day 7 Part 1 Solution", .enabled(if: !Day07.input.isEmpty, "no puzzle input yet"))
    func testDay07_part1_solution() async {
        await expectAnswer(Day07(input: Day07.input).part1(), "19379,10762")
    }

    // Made-up instructions where no location can be found one line at a time.
    // Y and Z are each described through the other, so they have to be solved
    // together: Y = (4, 6) and Z = (8, 2). X is halfway between them.
    @Test("Day 7 Part 2", .tags(.testInput))
    func testDay07_part2() async {
        let tangled = """
        A is at 6,4
        A is between Y and Z
        Z is +4,-4 from Y
        X is between Z and Y
        """
        await expectAnswer(Day07(input: tangled).part2(), "6,4")
    }

    @Test("Day 7 Part 2 Solution", .enabled(if: !Day07.input.isEmpty, "no puzzle input yet"))
    func testDay07_part2_solution() async {
        await expectAnswer(Day07(input: Day07.input).part2(), "17818,10125")
    }
}

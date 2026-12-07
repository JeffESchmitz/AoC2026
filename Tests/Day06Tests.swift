//
// Advent of Code 2026 Day 6 Tests
//

import AoCTools
import Testing
@testable import AdventOfCode

// The puzzle's public example. It unfolds into a 3 by 3 grid with light 6 in the middle.
private let exampleManual = """
7-8
6-9,8
1-4,6
5-7,6,2
9-2,4
3-1
8-3
"""

// The solution tests are skipped until `./input.sh 6` has downloaded the puzzle
// input.
@Suite("Day 6 Tests")
struct Day06Tests {
    @Test("Day 6 Part 1", .tags(.testInput))
    func testDay06_part1() async {
        await expectAnswer(Day06(input: exampleManual).part1(), 6)
    }

    @Test("Day 6 Part 1 Solution", .enabled(if: !Day06.input.isEmpty, "no puzzle input yet"))
    func testDay06_part1_solution() async {
        await expectAnswer(Day06(input: Day06.input).part1(), 1024)
    }

    // The puzzle pins lights 1, 2 and 3 of its example and says where light 7 lands.
    @Test("Day 6 Part 2", .tags(.testInput))
    func testDay06_part2() async {
        let pins = [1: Point(11, 20), 2: Point(10, 22), 3: Point(12, 20)]
        let position = Day06(input: exampleManual).position(of: 7, pinning: pins)
        #expect(position == Point(12, 22))
    }

    @Test("Day 6 Part 2 Solution", .enabled(if: !Day06.input.isEmpty, "no puzzle input yet"))
    func testDay06_part2_solution() async {
        await expectAnswer(Day06(input: Day06.input).part2(), "34,52")
    }
}

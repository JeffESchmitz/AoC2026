//
// Advent of Code 2026 Day 10 Tests
//

import Testing
@testable import AdventOfCode

// The puzzle's public example. Sending each instruction to one robot, its three
// regions need 28, 36 and 48 instructions, which multiply to 48384. Broadcasting
// each instruction to every robot, they need 21, 16 and 34, which multiply to 11424.
private let exampleRegions = """
###################
#@#...#@....#@....#
#.#.#.#.###.#.#####
#...#.#.#.#.#.#...#
#.#####.#.#.#.#.#.#
#....S#...#S#...#S#
###################

#########################
#@..#.#@....#@..#.#@....#
#.###.#.#####.#.#.#####.#
#.....#.#...#.#.#.#.#...#
#####.#.#.###.###.#.#.###
#....S#....S#....S#....S#
#########################

#########################
#@..#...#@....#.#@......#
#.#.#.#.#.#####.#.#.#####
#.#...#.#.#.....#.#.....#
#.#######.#.###.#.#####.#
#...#...#.#...#.#.#...#.#
#.#.#.###.###.#.#.###.#.#
#.#....S#.....#S#...#..S#
#########################
"""

// The solution tests are skipped until `./input.sh 10` has downloaded the puzzle
// input.
@Suite("Day 10 Tests")
struct Day10Tests {
    @Test("Day 10 Part 1", .tags(.testInput))
    func testDay10_part1() async {
        await expectAnswer(Day10(input: exampleRegions).part1(), 48_384)
    }

    // The example's regions on their own, with the count the puzzle gives for each.
    @Test("Day 10 Part 1 each region", .tags(.testInput), arguments: zip(0..<3, [28, 36, 48]))
    func testDay10_part1_eachRegion(index: Int, instructions: Int) async {
        let region = exampleRegions
            .split(separator: "\n\n")
            .map(String.init)[index]
        await expectAnswer(Day10(input: region).part1(), instructions)
    }

    @Test("Day 10 Part 1 Solution", .enabled(if: !Day10.input.isEmpty, "no puzzle input yet"))
    func testDay10_part1_solution() async {
        await expectAnswer(Day10(input: Day10.input).part1(), 57_388_498_944)
    }

    @Test("Day 10 Part 2", .tags(.testInput))
    func testDay10_part2() async {
        await expectAnswer(Day10(input: exampleRegions).part2(), 11_424)
    }

    @Test("Day 10 Part 2 each region", .tags(.testInput), arguments: zip(0..<3, [21, 16, 34]))
    func testDay10_part2_eachRegion(index: Int, instructions: Int) async {
        let region = exampleRegions
            .split(separator: "\n\n")
            .map(String.init)[index]
        await expectAnswer(Day10(input: region).part2(), instructions)
    }

    @Test("Day 10 Part 2 Solution", .enabled(if: !Day10.input.isEmpty, "no puzzle input yet"))
    func testDay10_part2_solution() async {
        await expectAnswer(Day10(input: Day10.input).part2(), 1_097_652_175)
    }
}

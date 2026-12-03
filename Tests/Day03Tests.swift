//
// Advent of Code 2026 Day 3 Tests
//

import Testing
@testable import AdventOfCode

// Paste the example input from the puzzle description here.
fileprivate let testInput = """
#.#.#
.....
#.#.#
.....
#.#.#
"""

// More examples from the puzzle description, each with its published count.
fileprivate let moreExamples: [(map: String, squares: Int)] = [
    ("""
    #...#
    .....
    .....
    .....
    #...#
    """, 1),
    ("""
    .....
    .....
    .##..
    .##..
    .....
    """, 1),
    ("""
    #.###
    .##.#
    ##.##
    .#.#.
    .##.#
    """, 1),
    ("""
    #..#
    .##.
    .##.
    #..#
    """, 2),
    ("""
    #...#..
    .......
    ..#...#
    .......
    #...#..
    .......
    ..#...#
    """, 2),
    ("""
    .##..
    .##.#
    .....
    #.##.
    ..##.
    """, 2),
    ("""
    #####
    #####
    #####
    #####
    #####
    """, 30)
]

// The example tests are skipped until `testInput` is filled in, and the solution
// tests until `./input.sh 3` has downloaded the puzzle input.
// Replace each `nil` with the expected answer. Until then the test fails and
// reports the answer your code computed.
@Suite("Day 3 Tests")
struct Day03Tests {
    @Test("Day 3 Part 1", .tags(.testInput), .enabled(if: !testInput.isEmpty, "no example input yet"))
    func testDay03_part1() async {
        let day = Day03(input: testInput)
        await expectAnswer(day.part1(), 5)
    }

    @Test("Day 3 Part 1 more examples", .tags(.testInput), arguments: moreExamples)
    func testDay03_part1_moreExamples(map: String, squares: Int) async {
        let day = Day03(input: map)
        await expectAnswer(day.part1(), squares)
    }

    @Test("Day 3 Part 1 Solution", .enabled(if: !Day03.input.isEmpty, "no puzzle input yet"))
    func testDay03_part1_solution() async {
        let day = Day03(input: Day03.input)
        await expectAnswer(day.part1(), nil)
    }

    @Test("Day 3 Part 2", .tags(.testInput), .enabled(if: !testInput.isEmpty, "no example input yet"))
    func testDay03_part2() async {
        let day = Day03(input: testInput)
        await expectAnswer(day.part2(), nil)
    }

    @Test("Day 3 Part 2 Solution", .enabled(if: !Day03.input.isEmpty, "no puzzle input yet"))
    func testDay03_part2_solution() async {
        let day = Day03(input: Day03.input)
        await expectAnswer(day.part2(), nil)
    }
}

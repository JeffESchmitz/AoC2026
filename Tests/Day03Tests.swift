//
// Advent of Code 2026 Day 3 Tests
//

import Testing
@testable import AdventOfCode

// The puzzle's public examples for grid-aligned squares.
private let gridAlignedExamples: [(map: String, squares: Int)] = [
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
    #.#.#
    .....
    #.#.#
    .....
    #.#.#
    """, 5),
    ("""
    #####
    #####
    #####
    #####
    #####
    """, 30)
]

// The puzzle's public examples for squares at any rotation, plus Part 1's
// five-square map, which gains one tilted square through its edge midpoints.
private let rotatedExamples: [(map: String, squares: Int)] = [
    ("""
    #...#
    .....
    .....
    .....
    #...#
    """, 1),
    ("""
    .#...
    ....#
    .....
    #....
    ...#.
    """, 1),
    ("""
    ..#..
    .....
    #...#
    .....
    ..#..
    """, 1),
    ("""
    ....#..
    .......
    #......
    .......
    ......#
    .......
    ..#....
    """, 1),
    ("""
    #..#..#
    .......
    .......
    #..#..#
    .......
    .......
    #..#..#
    """, 6),
    ("""
    ..#....
    ....#..
    .#....#
    ...#...
    #....#.
    ..#....
    ....#..
    """, 6),
    ("""
    #.###
    .##.#
    ##.##
    .#.#.
    .##.#
    """, 5),
    ("""
    #.#.#
    .....
    #.#.#
    .....
    #.#.#
    """, 6),
    ("""
    #######
    #######
    #######
    #######
    #######
    #######
    #######
    """, 196)
]

// The solution tests are skipped until `./input.sh 3` has downloaded the puzzle input.
@Suite("Day 3 Tests")
struct Day03Tests {
    @Test("Day 3 Part 1", .tags(.testInput), arguments: gridAlignedExamples)
    func testDay03_part1(map: String, squares: Int) async {
        await expectAnswer(Day03(input: map).part1(), squares)
    }

    @Test("Day 3 Part 1 Solution", .enabled(if: !Day03.input.isEmpty, "no puzzle input yet"))
    func testDay03_part1_solution() async {
        await expectAnswer(Day03(input: Day03.input).part1(), 390)
    }

    @Test("Day 3 Part 2", .tags(.testInput), arguments: rotatedExamples)
    func testDay03_part2(map: String, squares: Int) async {
        await expectAnswer(Day03(input: map).part2(), squares)
    }

    @Test("Day 3 Part 2 Solution", .enabled(if: !Day03.input.isEmpty, "no puzzle input yet"))
    func testDay03_part2_solution() async {
        await expectAnswer(Day03(input: Day03.input).part2(), 2408)
    }
}

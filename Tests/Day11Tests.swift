//
// Advent of Code 2026 Day 11 Tests
//

import Testing
@testable import AdventOfCode

// The puzzle's public example, one instruction per row: what it does, and the
// condition that follows "if" when it has one. Item 2026 comes out as location
// 3545, and 40 location IDs give item 2026.
private let exampleInstructions: [(operation: String, condition: String?)] = [
    ("acc = acc + 48", "acc < 460"),
    ("acc = 1538 - acc", nil),
    ("acc = 2109 - acc", "acc > 1055"),
    ("acc = acc + 513", nil),
    ("acc = acc + -8", "acc > 1554"),
    ("acc = 3937 - acc", nil),
    ("acc = 4773 - acc", "acc > 2385"),
    ("acc = acc + 1", "acc > 2380"),
    ("acc = 4765 - acc", "acc < 2382"),
    ("acc = acc + -1", "acc < 2384"),
    ("acc = 4769 - acc", "acc < 2385"),
    ("acc = acc + -359", nil)
]

// The rows as the software's text, one instruction per line.
private let exampleProgram = exampleInstructions
    .map { operation, condition in
        [operation, condition]
            .compactMap(\.self)
            .joined(separator: " if ")
    }
    .joined(separator: "\n")

// The solution tests are skipped until `./input.sh 11` has downloaded the puzzle
// input.
@Suite("Day 11 Tests")
struct Day11Tests {
    @Test("Day 11 Part 1", .tags(.testInput))
    func testDay11_part1() async {
        await expectAnswer(Day11(input: exampleProgram).part1(), 3545)
    }

    @Test("Day 11 Part 1 Solution", .enabled(if: !Day11.input.isEmpty, "no puzzle input yet"))
    func testDay11_part1_solution() async {
        await expectAnswer(Day11(input: Day11.input).part1(), 17_278_216)
    }

    @Test("Day 11 Part 2", .tags(.testInput))
    func testDay11_part2() async {
        await expectAnswer(Day11(input: exampleProgram).part2(), 40)
    }

    @Test("Day 11 Part 2 Solution", .enabled(if: !Day11.input.isEmpty, "no puzzle input yet"))
    func testDay11_part2_solution() async {
        await expectAnswer(Day11(input: Day11.input).part2(), 129_567_849_907_352)
    }
}

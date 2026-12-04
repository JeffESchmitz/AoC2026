//
// Advent of Code 2026 Day 4 Tests
//

import Testing
@testable import AdventOfCode

// The puzzle's public examples, each with its published cost.
private let examples: [(barcode: String, cost: Int)] = [
    ("rgbrgbrgbr", 3),
    ("?rv", 2),
    ("o??v???y", 5),
    ("??bg?v??", 4),
    ("??b?????", 1),
    ("???", 1)
]

// The puzzle's public example for Part 2: joined into one barcode, it needs 16.
private let joinedExample = """
rro??
?g
?g???
??r?????
??g?
??
yy?v?o
???v
b?g??
?y??v?or
????r?o
??
?????
?r??v?r
"""

// The solution tests are skipped until `./input.sh 4` has downloaded the puzzle input.
@Suite("Day 4 Tests")
struct Day04Tests {
    @Test("Day 4 Part 1", .tags(.testInput), arguments: examples)
    func testDay04_part1(barcode: String, cost: Int) async {
        await expectAnswer(Day04(input: barcode).part1(), cost)
    }

    // The puzzle adds the six costs up to 16.
    @Test("Day 4 Part 1 total", .tags(.testInput))
    func testDay04_part1_total() async {
        let input = examples
            .map(\.barcode)
            .joined(separator: "\n")
        await expectAnswer(Day04(input: input).part1(), 16)
    }

    @Test("Day 4 Part 1 Solution", .enabled(if: !Day04.input.isEmpty, "no puzzle input yet"))
    func testDay04_part1_solution() async {
        await expectAnswer(Day04(input: Day04.input).part1(), 7924)
    }

    @Test("Day 4 Part 2", .tags(.testInput))
    func testDay04_part2() async {
        await expectAnswer(Day04(input: joinedExample).part2(), 16)
    }

    @Test("Day 4 Part 2 Solution", .enabled(if: !Day04.input.isEmpty, "no puzzle input yet"))
    func testDay04_part2_solution() async {
        await expectAnswer(Day04(input: Day04.input).part2(), 1872)
    }
}

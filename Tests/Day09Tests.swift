//
// Advent of Code 2026 Day 9 Tests
//

import Testing
@testable import AdventOfCode

// The puzzle's three public example mainboards.
private let firstSketch = """
...#..
......
F...F.
L..7..
......
...#..
"""

private let finishedLoop = """
F-7
|#|
L-J
"""

private let largerSketch = """
..........
.|.F..|...
..|....-..
...L.F-..J
L...#...-.
.....-...|
..7#L..|..
|.........
..||..-.-.
..........
"""

// The published print times after deducing what the neighbors settle.
private let deducedExamples: [(sketch: String, printTime: Int)] = [
    (firstSketch, 290_521), (finishedLoop, 50_104), (largerSketch, 1_853_455)
]

// The published print times after repairing every trace into one loop. The
// finished loop has no damaged traces, so its time is the same as before.
private let repairedExamples: [(sketch: String, printTime: Int)] = [
    (firstSketch, 662_985), (finishedLoop, 50_104), (largerSketch, 2_663_193)
]

// The solution tests are skipped until `./input.sh 9` has downloaded the puzzle
// input.
@Suite("Day 9 Tests")
struct Day09Tests {
    @Test("Day 9 Part 1", .tags(.testInput), arguments: deducedExamples)
    func testDay09_part1(sketch: String, printTime: Int) async {
        await expectAnswer(Day09(input: sketch).part1(), printTime)
    }

    @Test("Day 9 Part 1 Solution", .enabled(if: !Day09.input.isEmpty, "no puzzle input yet"))
    func testDay09_part1_solution() async {
        await expectAnswer(Day09(input: Day09.input).part1(), 8_027_335_701)
    }

    @Test("Day 9 Part 2", .tags(.testInput), arguments: repairedExamples)
    func testDay09_part2(sketch: String, printTime: Int) async {
        await expectAnswer(Day09(input: sketch).part2(), printTime)
    }

    @Test("Day 9 Part 2 Solution", .enabled(if: !Day09.input.isEmpty, "no puzzle input yet"))
    func testDay09_part2_solution() async {
        await expectAnswer(Day09(input: Day09.input).part2(), 8_736_555_205)
    }
}

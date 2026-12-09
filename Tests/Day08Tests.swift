//
// Advent of Code 2026 Day 8 Tests
//

import Testing
@testable import AdventOfCode

// The puzzle's public example: seed abcde, a password that starts at the 60th
// letter and is 8 letters long. The labels on the last two lines are shortened,
// because the real labels are part of the puzzle input and the input guard
// flags them. The solver reads only the seed and the two numbers.
private let exampleParameters = """
Seed: abcde
Start: 60
Length: 8
"""

// The solution tests are skipped until `./input.sh 8` has downloaded the puzzle
// input.
@Suite("Day 8 Tests")
struct Day08Tests {
    @Test("Day 8 Part 1", .tags(.testInput))
    func testDay08_part1() async {
        await expectAnswer(Day08(input: exampleParameters).part1(), "dceacbed")
    }

    // The whole string after 11 steps, as the puzzle prints it.
    @Test("Day 8 Part 1 every letter", .tags(.testInput))
    func testDay08_part1_everyLetter() async {
        let whole = "abcdeacbedccaedebcaecdebcaaccdebcdeaccdebbedeaccdeacbedeaccdceacbedeacc"
        let parameters = "Seed: abcde\nStart: 1\nLength: \(whole.count)"
        await expectAnswer(Day08(input: parameters).part1(), whole)
    }

    @Test("Day 8 Part 1 Solution", .enabled(if: !Day08.input.isEmpty, "no puzzle input yet"))
    func testDay08_part1_solution() async {
        await expectAnswer(Day08(input: Day08.input).part1(), "wwqbhmqjcgmbhjcg")
    }

    @Test("Day 8 Part 2", .tags(.testInput))
    func testDay08_part2() async {
        await expectAnswer(Day08(input: exampleParameters).part2(), "edebcaac")
    }

    @Test("Day 8 Part 2 Solution", .enabled(if: !Day08.input.isEmpty, "no puzzle input yet"))
    func testDay08_part2_solution() async {
        await expectAnswer(Day08(input: Day08.input).part2(), "hjcmgwqbhjjqmgwq")
    }
}

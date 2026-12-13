//
// Advent of Code 2026 Day 12 Tests
//

import Testing
@testable import AdventOfCode

// One room type of the puzzle's public example: its name, its layout (the rooms
// it is filled with in recursive mode) and its shape in mundane mode.
private struct ExampleRoom {
    let name: Character
    let layout: String
    let shape: String
}

private let exampleRooms = [
    ExampleRoom(
        name: "T",
        layout: """
        92tt9
        2929t
        TTt2T
        ttt29
        99t9t
        """,
        shape: """
        ##.##
        ##..#
        ..#..
        #...#
        ##.##
        """
    ),
    ExampleRoom(
        name: "t",
        layout: """
        t9tt9
        9t2tt
        t9t9t
        tt22t
        9tt29
        """,
        shape: """
        ##.##
        ##..#
        ..#..
        #..##
        ##.##
        """
    ),
    ExampleRoom(
        name: "9",
        layout: """
        92229
        ttt9t
        t2ttt
        t9t29
        9tt9t
        """,
        shape: """
        ##.##
        ###.#
        ..#..
        #.###
        ##.##
        """
    ),
    ExampleRoom(
        name: "2",
        layout: """
        92299
        222t2
        222t2
        9t222
        29229
        """,
        shape: """
        ##.##
        #..##
        ..#..
        ##..#
        ##.##
        """
    )
]

// The rooms as the schematic's text. Each room is a line with its name in
// quotes, then its layout, then its shape, with blank lines between them.
private let exampleSchematic = exampleRooms
    .map { room in
        ["Room \"\(room.name)\":", room.layout, room.shape].joined(separator: "\n\n")
    }
    .joined(separator: "\n\n\n")

// Day 12 has no second puzzle, so there are no Part 2 tests. The solution test
// is skipped until `./input.sh 12` has downloaded the puzzle input.
@Suite("Day 12 Tests")
struct Day12Tests {
    @Test("Day 12 Part 1", .tags(.testInput))
    func testDay12_part1() async {
        await expectAnswer(Day12(input: exampleSchematic).part1(), 19_472_200)
    }

    // The puzzle gives 40 steps with no expansions and 19472200 after eight.
    // The counts for one and two expansions come from walking the full map.
    @Test("Day 12 Part 1 by expansions", .tags(.testInput), arguments: zip([0, 1, 2, 8], [40, 222, 1168, 19_472_200]))
    func testDay12_part1_byExpansions(expansions: Int, steps: Int) {
        #expect(Day12(input: exampleSchematic).fewestSteps(afterExpansions: expansions) == steps)
    }

    @Test("Day 12 Part 1 Solution", .enabled(if: !Day12.input.isEmpty, "no puzzle input yet"))
    func testDay12_part1_solution() async {
        await expectAnswer(Day12(input: Day12.input).part1(), 880_280_834_374_996)
    }
}

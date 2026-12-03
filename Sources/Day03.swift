//
// Advent of Code 2026 Day 3
//
// https://adventofcode.com/2026/day/3
//

import AoCTools

final class Day03: AdventOfCodeDay {
    let title = "Foggy Forest"

    /// The map: `true` is a tree, `false` is ground. x is the column, y is the row.
    private let grid: Grid<Bool>

    init(input: String) {
        grid = Grid<Bool>.parse(input)
    }

    /// Off-map positions are missing from the dictionary, so they count as "no tree".
    private func hasTree(at point: Point) -> Bool {
        grid.points[point] == true
    }

    /// How many squares have their top-left corner on this tree. A square is fixed
    /// by its top-left corner and side length, so trying every side that still fits
    /// on the map counts each square exactly once.
    private func squares(withTopLeft corner: Point) -> Int {
        let longestSide = min(grid.maxX - corner.x, grid.maxY - corner.y)
        return stride(from: 1, through: longestSide, by: 1).count { side in
            hasTree(at: corner + Point(side, 0))
                && hasTree(at: corner + Point(0, side))
                && hasTree(at: corner + Point(side, side))
        }
    }

    func part1() async -> Int {
        grid.points
            .filter { _, isTree in isTree }
            .map { corner, _ in squares(withTopLeft: corner) }
            .sum()
    }

    func part2() async -> Int {
        0
    }
}

//
// Advent of Code 2026 Day 3
//
// https://adventofcode.com/2026/day/3
//

import AoCTools

final class Day03: AdventOfCodeDay {
    let title = "Foggy Forest"

    private let trees: Set<Point>

    init(input: String) {
        trees = Set(Grid<Bool>.parse(input).points.filter(\.value).keys)
    }

    /// Counts squares from pairs of trees. A pair is one side, `corner` to `next`, and
    /// the other two corners are that side turned a quarter. Around a square the four
    /// sides point four different ways and exactly one has x > 0 and y >= 0, so keeping
    /// only sides like that counts each square once.
    private func squares(countingSide isCounted: (Point) -> Bool) -> Int {
        trees
            .map { corner in
                trees.count { next in
                    let side = next - corner
                    let turn = side.rotated(by: 90)
                    return isCounted(side) && trees.contains(corner + turn) && trees.contains(next + turn)
                }
            }
            .sum()
    }

    /// Grid-aligned squares, each counted by its top side.
    func part1() async -> Int {
        squares { side in side.x > 0 && side.y == 0 }
    }

    /// Squares at any rotation.
    func part2() async -> Int {
        squares { side in side.x > 0 && side.y >= 0 }
    }
}

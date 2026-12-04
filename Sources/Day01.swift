//
// Advent of Code 2026 Day 1
//
// https://adventofcode.com/2026/day/1
//

import AoCTools

final class Day01: AdventOfCodeDay {
    let title = "Dusty Shed"

    /// Distinct IDs from least to most common; ties broken by ID so the result is deterministic.
    private let idsByFrequency: [Int]

    init(input: String) {
        idsByFrequency = Dictionary(grouping: input.fastIntegers(), by: \.self)
            .map { id, occurrences in
                Tally(id: id, count: occurrences.count)
            }
            .sorted()
            .map(\.id)
    }

    /// How often one ID appears. Orders by count, then by ID to break ties.
    private struct Tally: Comparable {
        let id: Int
        let count: Int

        static func < (lhs: Tally, rhs: Tally) -> Bool {
            (lhs.count, lhs.id) < (rhs.count, rhs.id)
        }
    }

    func part1() async -> Int {
        idsByFrequency
            .suffix(3)
            .product()
    }

    func part2() async -> Int {
        idsByFrequency
            .prefix(3)
            .product()
    }
}

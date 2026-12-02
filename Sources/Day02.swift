//
// Advent of Code 2026 Day 2
//
// https://adventofcode.com/2026/day/2
//

import AoCTools

final class Day02: AdventOfCodeDay {
    let title = "Fulminating Farmland"

    /// The waypoint colors in track order. A color's index is its place in the lap.
    private static let colors = Array("roygbv")
    private static let lap = colors.count

    /// The program as lap positions, 0 (red) through 5 (violet).
    private let program: [Int]

    init(input: String) {
        program = input.compactMap(Self.colors.firstIndex(of:))
    }

    /// Total distance for a route that starts on red. Each hop is 1...6 waypoints:
    /// the same color again is a full lap, never 0.
    private static func distance(of route: [Int]) -> Int {
        zip([0] + route, route)
            .map { from, to in (to - from + lap - 1) % lap + 1 }
            .sum()
    }

    func part1() async -> Int {
        Self.distance(of: program)
    }

    /// Always taking the farthest remaining color means staying put until a color
    /// runs out, then dropping back to the nearest one behind. That is one backward
    /// lap from red: every red, then violet, blue, green, yellow and orange.
    func part2() async -> Int {
        func stepsBehindRed(_ color: Int) -> Int { (Self.lap - color) % Self.lap }
        return Self.distance(of: program.sorted { stepsBehindRed($0) < stepsBehindRed($1) })
    }
}

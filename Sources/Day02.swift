//
// Advent of Code 2026 Day 2
//
// https://adventofcode.com/2026/day/2
//

import AoCTools

final class Day02: AdventOfCodeDay {
    let title = "Fulminating Farmland"

    /// The waypoint colors in track order. A color's index is its position in the cycle.
    private static let cycle = Array("roygbv")

    /// The program as cycle positions, 0 (red) through 5 (violet).
    private let program: [Int]

    init(input: String) {
        program = input.compactMap { Self.cycle.firstIndex(of: $0) }
    }

    /// Steps from a waypoint of color `from` to the next waypoint of color `to`.
    /// Always 1...6: the same color means a full lap, never 0.
    private static func hop(from: Int, to: Int) -> Int {
        (to - from + 5) % cycle.count + 1
    }

    func part1() async -> Int {
        var color = 0 // the robot starts on red
        var distance = 0
        for next in program {
            distance += Self.hop(from: color, to: next)
            color = next
        }
        return distance
    }

    /// Rearranges the program greedily: before each move, use whichever remaining
    /// color takes the robot farthest. Only the count of each color matters.
    func part2() async -> Int {
        var remaining = Array(repeating: 0, count: Self.cycle.count)
        for next in program {
            remaining[next] += 1
        }

        var color = 0 // the robot starts on red
        var distance = 0
        for _ in program {
            // From `color`, the farthest move is the same color (6), then the one
            // just behind it (5), and so on. Step back until a color is left.
            let next = (0..<Self.cycle.count)
                .map { (color - $0 + Self.cycle.count) % Self.cycle.count }
                .first { remaining[$0] > 0 }!
            remaining[next] -= 1
            distance += Self.hop(from: color, to: next)
            color = next
        }
        return distance
    }
}

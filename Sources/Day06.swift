//
// Advent of Code 2026 Day 6
//
// https://adventofcode.com/2026/day/6
//

import AoCTools

final class Day06: AdventOfCodeDay {
    let title = "Obscured Airfield"

    /// The lights each light is wired to. Every wire is stored from both of its ends.
    private let wires: [Int: Set<Int>]

    init(input: String) {
        var wires: [Int: Set<Int>] = [:]

        // A line such as `5-7,6,2` wires light 5 to lights 7, 6 and 2.
        for line in input.lines {
            let ids = line
                .split { character in
                    character == "-" || character == ","
                }
                .compactMap { id in
                    Int(id)
                }
            guard let light = ids.first else {
                continue
            }
            for other in ids.dropFirst() {
                wires[light, default: []].insert(other)
                wires[other, default: []].insert(light)
            }
        }
        self.wires = wires
    }

    /// How many wires the shortest route from `start` to each light follows.
    ///
    /// Each round steps along every wire from the lights found in the round
    /// before, and keeps only the lights that are new.
    private func steps(from start: Int) -> [Int: Int] {
        var steps = [start: 0]
        var newest: Set<Int> = [start]
        var round = 0

        while !newest.isEmpty {
            round += 1
            let neighbors = newest
                .flatMap { light in
                    wires[light, default: []]
                }
                .filter { light in
                    steps[light] == nil
                }
            newest = Set(neighbors)
            for light in newest {
                steps[light] = round
            }
        }
        return steps
    }

    /// The four corners are the only lights with exactly two wires.
    private var corners: [Int] {
        wires
            .filter { _, others in
                others.count == 2
            }
            .keys
            .sorted()
    }

    /// The middle light is the only one that is equally far from all four corners.
    func part1() async -> Int {
        let stepsFromEachCorner = corners
            .map { corner in
                steps(from: corner)
            }
        let middle = wires.keys
            .first { light in
                let stepsToCorners = stepsFromEachCorner
                    .map { steps in
                        steps[light]
                    }
                let isEquallyFar = Set(stepsToCorners).count == 1
                return isEquallyFar
            }
        return middle ?? 0  // no lights, so no middle
    }

    /// Where every light sits when the grid is laid flat with one corner at 0,0
    /// and the nearest other corner straight along the x axis from it.
    ///
    /// A light `column` steps across and `row` steps down is `column + row` wires
    /// from the first corner, and `(width - column) + row` wires from the second.
    /// Those two counts are enough to work out both numbers.
    private func flatLayout() -> [Int: Point] {
        guard let origin = corners.first else {
            return [:]
        }
        let stepsFromOrigin = steps(from: origin)
        let nearestCorner = corners
            .dropFirst()
            .min { first, second in
                stepsFromOrigin[first, default: 0] < stepsFromOrigin[second, default: 0]
            }
        guard let nearestCorner, let width = stepsFromOrigin[nearestCorner] else {
            return [:]
        }
        let stepsFromNearest = steps(from: nearestCorner)

        var layout: [Int: Point] = [:]
        for (light, fromOrigin) in stepsFromOrigin {
            guard let fromNearest = stepsFromNearest[light] else {
                continue
            }
            let column = (fromOrigin - fromNearest + width) / 2
            let row = fromOrigin - column
            layout[light] = Point(column, row)
        }
        return layout
    }

    /// One of the eight ways to turn and flip a grid: four quarter turns, each
    /// with and without a mirror image.
    private struct Orientation {
        let isMirrored: Bool
        let degrees: Int

        static let all = [false, true]
            .flatMap { isMirrored in
                [0, 90, 180, 270].map { degrees in
                    Orientation(isMirrored: isMirrored, degrees: degrees)
                }
            }

        func turned(_ point: Point) -> Point {
            let flipped = isMirrored ? Point(-point.x, point.y) : point
            return flipped.rotated(by: degrees)
        }
    }

    /// Where `light` ends up once the grid is turned, flipped and slid so that
    /// every pinned light sits on its given coordinates. `nil` if no way fits.
    ///
    /// Each orientation is tried in turn. The first pin fixes how far to slide
    /// the grid, and the orientation is right when the other pins land too.
    func position(of light: Int, pinning pins: [Int: Point]) -> Point? {
        let layout = flatLayout()
        guard let anchor = pins.first, let anchorSpot = layout[anchor.key], let spot = layout[light] else {
            return nil
        }

        for orientation in Orientation.all {
            let slide = anchor.value - orientation.turned(anchorSpot)
            let everyPinLands = pins.allSatisfy { pin, target in
                guard let pinSpot = layout[pin] else {
                    return false
                }
                return orientation.turned(pinSpot) + slide == target
            }
            if everyPinLands {
                return orientation.turned(spot) + slide
            }
        }
        return nil
    }

    /// The Part 2 text says where lights 1, 2 and 3 go, and asks for light 2026.
    func part2() async -> String {
        let pins = [1: Point(47, 30), 2: Point(29, 59), 3: Point(56, 35)]
        guard let position = position(of: 2026, pinning: pins) else {
            return ""  // no lights, or the pins fit no orientation
        }
        return "\(position.x),\(position.y)"
    }
}

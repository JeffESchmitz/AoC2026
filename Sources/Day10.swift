//
// Advent of Code 2026 Day 10
//
// https://adventofcode.com/2026/day/10
//

import AoCTools

final class Day10: AdventOfCodeDay {
    let title = "Icy Expanse"

    /// The regions of the map, which are separated by blank lines.
    private let regions: [Region]

    init(input: String) {
        regions = input
            .split(separator: "\n\n")
            .map { map in
                Region(map: String(map))
            }
    }

    /// One tile of a region's map.
    private enum Tile: Character, Drawable {
        case crystal = "#"
        case path = "."
        case robot = "@"
        case shelter = "S"

        var draw: Character {
            rawValue
        }
    }

    /// One robot's own part of a region: the tiles it can reach, numbered from
    /// 0, with the tile it starts on and the tile of its shelter.
    private struct Chamber {
        /// The four instructions, as positions in `Direction.cardinal`.
        static let directions = Direction.cardinal.indices

        let start: Int
        let shelter: Int

        /// `next[direction][tile]`, read through `tile(after:from:)`.
        private let next: [[Int]]

        /// `previous[direction][tile]`, read through `tiles(before:landingOn:)`.
        private let previous: [[[Int]]]

        var tileCount: Int {
            next[0].count
        }

        /// The tile a robot on `tile` is on after an instruction to move in
        /// `direction`. A blocked robot stays put.
        func tile(after direction: Int, from tile: Int) -> Int {
            next[direction][tile]
        }

        /// The tiles a robot could have been on before an instruction to move
        /// in `direction` left it on `tile`.
        func tiles(before direction: Int, landingOn tile: Int) -> [Int] {
            previous[direction][tile]
        }

        /// `nil` unless the robot can reach exactly one shelter and no other robot.
        init?(robot: Point, in region: Region) {
            let tiles = Region.steps(from: robot, on: region.open).keys.sorted()
            let number = Dictionary(uniqueKeysWithValues: zip(tiles, tiles.indices))
            let sheltersHere = region.shelters.compactMap { shelter in
                number[shelter]
            }
            let robotsHere = region.robots.filter { other in
                number[other] != nil
            }
            guard sheltersHere.count == 1, robotsHere.count == 1, let start = number[robot] else {
                return nil
            }
            self.start = start
            shelter = sheltersHere[0]
            next = Direction.cardinal.map { direction in
                tiles.indices.map { tile in
                    number[tiles[tile] + direction] ?? tile
                }
            }
            previous = next.map { nextTiles in
                var cameFrom = [[Int]](repeating: [], count: tiles.count)
                for (tile, landsOn) in nextTiles.enumerated() {
                    cameFrom[landsOn].append(tile)
                }
                return cameFrom
            }
        }
    }

    /// For two robots that hear the same instructions: the fewest instructions
    /// that bring both to their shelters, from every pair of tiles they could
    /// be on.
    private struct PairTable {
        /// Which two robots of the region this table is for.
        private let robots: (first: Int, second: Int)

        private let fewest: [Int?]
        private let secondTileCount: Int

        /// Works backward from "both in their shelters". Each round finds the
        /// pairs of tiles that are one instruction away from a pair found in
        /// the round before.
        init(_ firstRobot: Int, _ secondRobot: Int, of chambers: [Chamber]) {
            let first = chambers[firstRobot]
            let second = chambers[secondRobot]
            let width = second.tileCount
            var fewest = [Int?](repeating: nil, count: first.tileCount * width)
            var newest = [(first.shelter, second.shelter)]
            var round = 0
            fewest[first.shelter * width + second.shelter] = 0

            while !newest.isEmpty {
                round += 1
                var found: [(Int, Int)] = []
                for (firstTile, secondTile) in newest {
                    for direction in Chamber.directions {
                        for firstBefore in first.tiles(before: direction, landingOn: firstTile) {
                            let secondCameFrom = second.tiles(before: direction, landingOn: secondTile)
                            for secondBefore in secondCameFrom where fewest[firstBefore * width + secondBefore] == nil {
                                fewest[firstBefore * width + secondBefore] = round
                                found.append((firstBefore, secondBefore))
                            }
                        }
                    }
                }
                newest = found
            }
            robots = (firstRobot, secondRobot)
            self.fewest = fewest
            secondTileCount = width
        }

        /// The fewest instructions that bring this table's two robots home
        /// from `tiles`, which holds one tile per robot of the region. `nil`
        /// when no instructions do.
        func instructions(from tiles: [Int]) -> Int? {
            fewest[tiles[robots.first] * secondTileCount + tiles[robots.second]]
        }
    }

    /// How many instructions a group of robots still needs, at the least. It
    /// is the worst pair of robots, since the whole group can't finish sooner
    /// than any two of its robots could on their own.
    private struct Estimate {
        private let tables: [PairTable]

        /// One table for every two robots. A lone robot is paired with itself.
        init(for chambers: [Chamber]) {
            let robots = chambers.indices
            let pairs = robots.flatMap { first in
                robots
                    .filter { second in
                        second > first
                    }
                    .map { second in
                        (first, second)
                    }
            }
            let pairsOrLoneRobot = chambers.count == 1 ? [(0, 0)] : pairs
            tables = pairsOrLoneRobot.map { first, second in
                PairTable(first, second, of: chambers)
            }
        }

        /// `tiles` holds one tile per robot. `nil` when some pair of robots
        /// can never both get home from there.
        func instructionsStillNeeded(from tiles: [Int]) -> Int? {
            let perPair = tables.map { table in
                table.instructions(from: tiles)
            }
            let everyPairCanFinish = !perPair.contains(nil)
            return everyPairCanFinish ? perPair.compactMap(\.self).max() : nil
        }
    }

    /// The positions the search still has to go on from. Each is kept under
    /// its total: instructions used so far plus the estimate of those still
    /// needed.
    private struct Waiting {
        private var positions: [Int: [[Int]]] = [:]

        mutating func add(_ tiles: [Int], total: Int) {
            positions[total, default: []].append(tiles)
        }

        /// Takes out a position with the smallest total. `nil` when none are left.
        mutating func popSmallest() -> (total: Int, tiles: [Int])? {
            guard let smallestTotal = positions.keys.min(), let tiles = positions[smallestTotal]?.popLast() else {
                return nil
            }
            if positions[smallestTotal]?.isEmpty == true {
                positions[smallestTotal] = nil
            }
            return (smallestTotal, tiles)
        }
    }

    /// One group of robots, with the paths they can use and their shelters.
    private struct Region {
        /// Every tile a robot may stand on: paths, shelters and the tiles the
        /// robots start on.
        let open: Set<Point>
        let robots: [Point]
        let shelters: [Point]

        init(map: String) {
            let tiles = Grid<Tile>.parse(map).points
            let positions = { (wanted: Tile) in
                tiles
                    .filter { _, tile in
                        tile == wanted
                    }
                    .keys
                    .sorted()
            }
            robots = positions(.robot)
            shelters = positions(.shelter)
            open = Set(tiles.keys).subtracting(positions(.crystal))
        }

        /// How many instructions the shortest route from `start` to each open
        /// tile takes. Tiles that can't be reached are left out.
        ///
        /// Each round steps from the tiles found in the round before onto their
        /// open neighbors, and keeps only the tiles that are new.
        static func steps(from start: Point, on open: Set<Point>) -> [Point: Int] {
            var steps = [start: 0]
            var newest: Set<Point> = [start]
            var round = 0

            while !newest.isEmpty {
                round += 1
                let neighbors = newest
                    .flatMap { tile in
                        Direction.cardinal.map { direction in
                            tile + direction
                        }
                    }
                    .filter { tile in
                        open.contains(tile) && steps[tile] == nil
                    }
                newest = Set(neighbors)
                for tile in newest {
                    steps[tile] = round
                }
            }
            return steps
        }

        /// Part 1: the fewest instructions that put every robot on a shelter of
        /// its own, sending each instruction to one robot. `nil` if it can't be
        /// done.
        ///
        /// Robots are placed one at a time. `fewest` holds, for each set of
        /// shelters already taken, the fewest instructions that fill exactly
        /// that set. Placing the next robot tries every free shelter it can
        /// reach and keeps the cheapest way to fill each larger set.
        var fewestInstructions: Int? {
            var fewest: [Set<Point>: Int] = [[]: 0]

            for robot in robots {
                let stepsFromRobot = Self.steps(from: robot, on: open)
                var withThisRobot: [Set<Point>: Int] = [:]

                for (taken, instructions) in fewest {
                    for shelter in shelters where !taken.contains(shelter) {
                        guard let steps = stepsFromRobot[shelter] else {
                            continue
                        }
                        let total = instructions + steps
                        let nowTaken = taken.union([shelter])
                        withThisRobot[nowTaken] = min(withThisRobot[nowTaken] ?? total, total)
                    }
                }
                fewest = withThisRobot
            }
            return fewest.values.min()
        }

        /// Part 2: the fewest instructions that put every robot in its shelter
        /// at the same moment, when every robot hears every instruction. `nil`
        /// if it can't be done, or if two robots share a chamber.
        ///
        /// The search is over where all the robots are at once. It always goes
        /// on from the position whose total looks smallest: instructions used
        /// so far, plus an estimate of how many are still needed. The estimate
        /// is the worst pair of robots, since the whole group can't finish
        /// sooner than any two of its robots could on their own. Because the
        /// estimate never overshoots, the first time everyone is home is the
        /// fewest instructions.
        var fewestBroadcasts: Int? {
            let chambers = robots.compactMap { robot in
                Chamber(robot: robot, in: self)
            }
            guard chambers.count == robots.count, !chambers.isEmpty else {
                return nil
            }
            let estimate = Estimate(for: chambers)
            let start = chambers.map(\.start)
            let home = chambers.map(\.shelter)
            guard let firstEstimate = estimate.instructionsStillNeeded(from: start) else {
                return nil
            }
            var fewestSoFar = [start: 0]
            var waiting = Waiting()
            waiting.add(start, total: firstEstimate)

            while let (total, tiles) = waiting.popSmallest() {
                guard let used = fewestSoFar[tiles], let toGo = estimate.instructionsStillNeeded(from: tiles), used + toGo == total else {
                    continue  // a cheaper way to this position was found after it was queued
                }
                if tiles == home {
                    return used
                }
                for direction in Chamber.directions {
                    let moved = zip(chambers, tiles).map { chamber, tile in
                        chamber.tile(after: direction, from: tile)
                    }
                    let isCheaper = used + 1 < fewestSoFar[moved] ?? .max
                    guard isCheaper, let toGo = estimate.instructionsStillNeeded(from: moved) else {
                        continue
                    }
                    fewestSoFar[moved] = used + 1
                    waiting.add(moved, total: used + 1 + toGo)
                }
            }
            return nil
        }
    }

    /// One count per region, multiplied together. 0 if any region has no answer.
    private func product(of counts: [Int?]) -> Int {
        let solved = counts.compactMap(\.self)
        let everyRegionSolved = solved.count == regions.count
        guard everyRegionSolved, !regions.isEmpty else {
            return 0
        }
        return solved.product()
    }

    /// Each instruction goes to one robot.
    func part1() async -> Int {
        product(of: regions.map(\.fewestInstructions))
    }

    /// Each instruction goes to every robot in the region.
    func part2() async -> Int {
        product(of: regions.map(\.fewestBroadcasts))
    }
}

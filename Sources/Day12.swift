//
// Advent of Code 2026 Day 12
//
// https://adventofcode.com/2026/day/12
//

import AoCTools

final class Day12: AdventOfCodeDay {
    let title = "Unfathomable Workshop"

    /// The room that the whole workshop is one copy of.
    private static let workshop: Character = "T"

    /// How often the map of room names is expanded before the rooms are built.
    private static let expansions = 8

    /// Every type of room in the schematic, by its one-character name.
    private let rooms: [Character: Room]

    /// The schematic is sections separated by blank lines, three per room: a
    /// line with the room's name in quotes, its layout, and its shape.
    init(input: String) {
        let sections = input
            .lines
            .split(separator: "")
            .map { section in
                Array(section)
            }
        rooms = stride(from: 0, to: sections.count - 2, by: 3).reduce(into: [:]) { rooms, index in
            let nameInQuotes = sections[index][0]
                .split(separator: "\"")
                .dropFirst()
                .first
            guard let name = nameInQuotes?.first else {
                return
            }
            rooms[name] = Room(layout: sections[index + 1], shape: sections[index + 2])
        }
    }

    /// How many steps it takes to cross a room from the door on one side to
    /// the door on another: `steps[from][to]`. Two doors with no way between
    /// them have no entry.
    private typealias DoorSteps = [Direction: [Direction: Int]]

    /// One tile of a room's shape in mundane mode.
    private enum Tile: Character, Drawable {
        case wall = "#"
        case floor = "."

        var draw: Character {
            rawValue
        }
    }

    /// The door on one side of one room in a layout.
    private struct Doorway: Hashable {
        /// Where the room is in the layout.
        let room: Point
        let side: Direction
    }

    private struct Room {
        /// Recursive mode: the names of the rooms this room is filled with.
        let layout: [[Character]]

        /// Mundane mode: the steps between the room's four doors.
        let mundaneSteps: DoorSteps

        init(layout: [String], shape: [String]) {
            self.layout = layout.map { row in
                Array(row)
            }
            let floor = Grid<Tile>
                .parse(shape.joined(separator: "\n"))
                .points
                .filter { _, tile in
                    tile == .floor
                }
                .keys
            let doors = Direction.cardinal.compactMap { side in
                Set(floor)
                    .door(on: side, ofSquare: shape.count)
                    .map { door in
                        (side, door)
                    }
            }
            mundaneSteps = Dictionary(uniqueKeysWithValues: doors.map { from, start in
                let steps = Set(floor).steps(from: start)
                let toOtherDoors = doors.compactMap { to, door in
                    to == from ? nil : steps[door].map { count in
                        (to, count)
                    }
                }
                return (from, Dictionary(uniqueKeysWithValues: toOtherDoors))
            })
        }

        /// The doorway that leads out of the layout on `side`: the outer door
        /// of the middle room along that edge.
        ///
        /// Only that door matters. In every layout of the schematic, the outer
        /// doors of the other rooms along an edge lead to dead ends.
        private func outerDoor(on side: Direction) -> Doorway {
            let middle = layout.count / 2
            let room = Point(middle + side.offset.x * middle, middle + side.offset.y * middle)
            return Doorway(room: room, side: side)
        }

        /// Where one move from `doorway` can lead, and how many steps it takes:
        /// across its room to another of its doors, or through the doorway
        /// into the room next door.
        private func moves(from doorway: Doorway, crossing inner: [Character: DoorSteps]) -> [(Doorway, Int)] {
            let name = layout[doorway.room.y][doorway.room.x]
            let acrossTheRoom = (inner[name]?[doorway.side] ?? [:]).map { side, steps in
                (Doorway(room: doorway.room, side: side), steps)
            }
            let nextDoor = doorway.room + doorway.side
            let isInLayout = layout.indices.contains(nextDoor.y) && layout.indices.contains(nextDoor.x)
            let throughTheDoor = isInLayout ? [(Doorway(room: nextDoor, side: doorway.side.opposite), 1)] : []
            return acrossTheRoom + throughTheDoor
        }

        /// The fewest steps from the layout's outer door on `side` to every
        /// doorway that can be reached from it.
        ///
        /// A doorway goes back on the list whenever a shorter way to it turns
        /// up, so the search ends when no count can be lowered any more.
        private func fewestSteps(fromOuterDoorOn side: Direction, crossing inner: [Character: DoorSteps]) -> [Doorway: Int] {
            let start = outerDoor(on: side)
            var fewest = [start: 0]
            var toVisit = [start]
            var visited = 0

            while visited < toVisit.count {
                let doorway = toVisit[visited]
                let stepsSoFar = fewest[doorway] ?? 0
                visited += 1
                for (next, steps) in moves(from: doorway, crossing: inner) where stepsSoFar + steps < fewest[next] ?? .max {
                    fewest[next] = stepsSoFar + steps
                    toVisit.append(next)
                }
            }
            return fewest
        }

        /// The steps between this room's outer doors in recursive mode, when
        /// each room in its layout takes `inner` steps to cross.
        func steps(filledWith inner: [Character: DoorSteps]) -> DoorSteps {
            let sides = Direction.cardinal
            return Dictionary(uniqueKeysWithValues: sides.map { from in
                let fewest = fewestSteps(fromOuterDoorOn: from, crossing: inner)
                let toOtherDoors = sides.compactMap { to in
                    to == from ? nil : fewest[outerDoor(on: to)].map { count in
                        (to, count)
                    }
                }
                return (from, Dictionary(uniqueKeysWithValues: toOtherDoors))
            })
        }
    }

    /// The fewest steps from the front door on the left to the receiving
    /// department on the right, after the map of room names has been expanded
    /// `expansions` times. `nil` if there is no way through.
    ///
    /// The full map is never built. A room in recursive mode is crossed the
    /// same way at every size: in through the middle door of one side, out
    /// through the middle door of another. So each round only works out how
    /// many steps that takes for every room, one size up from the round before.
    func fewestSteps(afterExpansions expansions: Int) -> Int? {
        let mundane = rooms.mapValues(\.mundaneSteps)
        let built = (0...expansions).reduce(mundane) { inner, _ in
            rooms.mapValues { room in
                room.steps(filledWith: inner)
            }
        }
        return built[Self.workshop]?[.left]?[.right]
    }

    func part1() async -> Int {
        fewestSteps(afterExpansions: Self.expansions) ?? 0
    }

    /// Day 12 has no second puzzle. The last star is for collecting all the
    /// others, so there is nothing to work out.
    func part2() async -> Int {
        0
    }
}

extension Set<Point> {
    /// The floor tile on the `side` edge of a square shape, where the door is.
    fileprivate func door(on side: Direction, ofSquare size: Int) -> Point? {
        first { tile in
            switch side {
            case .up: tile.y == 0
            case .down: tile.y == size - 1
            case .left: tile.x == 0
            case .right: tile.x == size - 1
            default: false
            }
        }
    }

    /// How many steps the shortest walk from `start` to each of these tiles
    /// takes. Tiles that can't be reached are left out.
    ///
    /// Each round steps from the tiles found in the round before onto their
    /// neighbors, and keeps only the tiles that are new.
    fileprivate func steps(from start: Point) -> [Point: Int] {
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
                    contains(tile) && steps[tile] == nil
                }
            newest = Set(neighbors)
            for tile in newest {
                steps[tile] = round
            }
        }
        return steps
    }
}

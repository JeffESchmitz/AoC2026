//
// Advent of Code 2026 Day 9
//
// https://adventofcode.com/2026/day/9
//

import AoCTools

final class Day09: AdventOfCodeDay {
    let title = "Peaceful Parlor"

    /// The sketch of the mainboard, by position. x counts tiles from the left
    /// edge and y counts tiles from the top edge.
    private let sketch: [Point: Tile]

    init(input: String) {
        sketch = input.isEmpty ? [:] : Grid<Tile>.parse(input).points
    }

    /// One tile of the mainboard: an obstruction, a damaged trace, or a trace
    /// with a known shape.
    private enum Tile: Character, Drawable {
        case obstruction = "#"
        case damaged = "."
        case vertical = "|"
        case horizontal = "-"
        case downAndRight = "F"
        case downAndLeft = "7"
        case upAndRight = "L"
        case upAndLeft = "J"

        /// The six shapes a trace can have.
        static let traces: Set<Tile> = [.vertical, .horizontal, .downAndRight, .downAndLeft, .upAndRight, .upAndLeft]

        var draw: Character {
            rawValue
        }

        /// Whether a trace of this shape connects to the tile in a direction.
        func connects(_ direction: Direction) -> Bool {
            switch (self, direction) {
            case (.vertical, .n), (.vertical, .s),
                 (.horizontal, .w), (.horizontal, .e),
                 (.downAndRight, .s), (.downAndRight, .e),
                 (.downAndLeft, .s), (.downAndLeft, .w),
                 (.upAndRight, .n), (.upAndRight, .e),
                 (.upAndLeft, .n), (.upAndLeft, .w):
                true
            default:
                false
            }
        }

        /// How long the trace takes to print before its position is counted.
        var basePrintTime: Int {
            switch self {
            case .obstruction, .damaged: 0
            case .vertical: 2
            case .horizontal: 3
            case .downAndRight: 5
            case .downAndLeft: 7
            case .upAndRight: 11
            case .upAndLeft: 13
            }
        }
    }

    /// The mainboard while it is being repaired: for every trace tile, the
    /// shapes it could still be. A tile is decided when one shape is left.
    private struct Board {
        private var options: [Point: Set<Tile>]

        /// The tiles whose options have to be checked against their neighbors again.
        private var unchecked: Set<Point>

        /// True once some tile has no shape left, or a loop closed too early.
        private(set) var isImpossible = false

        init(sketch: [Point: Tile]) {
            options = sketch
                .filter { _, tile in
                    tile != .obstruction
                }
                .mapValues { tile in
                    tile == .damaged ? Tile.traces : [tile]
                }
            unchecked = Set(options.keys)
        }

        // MARK: Rule 1: a trace and its neighbor have to agree

        /// Whether a shape at a position agrees with what its four neighbors
        /// could still be.
        ///
        /// Where the shape connects, the neighbor needs a shape that connects
        /// back. Where it doesn't, the neighbor needs a shape that stays apart.
        /// The edge of the board and an obstruction always stay apart.
        private func fits(_ shape: Tile, at position: Point) -> Bool {
            Direction.cardinal
                .allSatisfy { direction in
                    let neighbor = options[position + direction] ?? []
                    let canConnectBack = neighbor.contains { other in
                        other.connects(direction.opposite)
                    }
                    let canStayApart = neighbor.isEmpty || neighbor.contains { other in
                        !other.connects(direction.opposite)
                    }
                    return shape.connects(direction) ? canConnectBack : canStayApart
                }
        }

        /// Drops every shape that no longer fits its neighbors. Each tile that
        /// loses a shape sends its neighbors back for another check, until
        /// nothing changes.
        mutating func fitToNeighbors() {
            while !isImpossible, let position = unchecked.popFirst() {
                guard let shapes = options[position] else {
                    continue
                }
                let stillFit = shapes
                    .filter { shape in
                        fits(shape, at: position)
                    }
                guard stillFit != shapes else {
                    continue
                }
                keep(stillFit, at: position)
            }
        }

        /// Narrows a tile's options and sends its neighbors back for a check.
        private mutating func keep(_ shapes: Set<Tile>, at position: Point) {
            options[position] = shapes
            isImpossible = isImpossible || shapes.isEmpty
            for direction in Direction.cardinal {
                unchecked.insert(position + direction)
            }
        }

        // MARK: Rule 2: the traces have to form one loop

        /// The directions in which a wire is certain at a tile: every shape the
        /// tile could still be connects that way.
        private func certainWires(at position: Point) -> [Direction] {
            guard let shapes = options[position] else {
                return []
            }
            return Direction.cardinal
                .filter { direction in
                    shapes.allSatisfy { shape in
                        shape.connects(direction)
                    }
                }
        }

        /// Stops any run of certain wires from closing into a loop that leaves
        /// tiles out.
        ///
        /// A run is a chain of tiles joined by certain wires. If its two ends
        /// sit next to each other, a wire between them would close the loop,
        /// so both ends lose the shapes that connect that way. A run that has
        /// already closed early makes the board impossible.
        mutating func forbidEarlyLoops() {
            var seen: Set<Point> = []

            for start in options.keys where !seen.contains(start) {
                var run: [Point] = []
                var wireEnds = 0
                var toVisit = [start]
                seen.insert(start)

                while let position = toVisit.popLast() {
                    run.append(position)
                    for direction in certainWires(at: position) {
                        let next = position + direction
                        wireEnds += 1
                        if options[next] != nil, seen.insert(next).inserted {
                            toVisit.append(next)
                        }
                    }
                }
                let isWholeBoard = run.count == options.count
                let isClosed = wireEnds / 2 >= run.count
                if isWholeBoard {
                    continue
                }
                if isClosed {
                    isImpossible = true
                    return
                }
                let ends = run
                    .filter { position in
                        certainWires(at: position).count == 1
                    }
                guard ends.count == 2 else {
                    continue
                }
                forbidWire(from: ends[0], to: ends[1])
            }
        }

        /// If two tiles are neighbors with no certain wire between them yet,
        /// removes the shapes that would join them.
        private mutating func forbidWire(from first: Point, to second: Point) {
            let joined = certainWires(at: first)

            for direction in Direction.cardinal where first + direction == second && !joined.contains(direction) {
                let firstApart = (options[first] ?? [])
                    .filter { shape in
                        !shape.connects(direction)
                    }
                let secondApart = (options[second] ?? [])
                    .filter { shape in
                        !shape.connects(direction.opposite)
                    }
                keep(firstApart, at: first)
                keep(secondApart, at: second)
            }
        }

        // MARK: Search

        /// Applies both rules until neither changes anything.
        private mutating func settle() {
            repeat {
                fitToNeighbors()
                forbidEarlyLoops()
            } while !unchecked.isEmpty && !isImpossible
        }

        /// The board with every trace decided, so that they all form one closed
        /// loop. `nil` if that can't be done.
        ///
        /// The two rules settle most tiles. For what is left, pick the tile
        /// with the fewest shapes, try each shape, and keep the first one that
        /// leads to a finished board.
        func completed() -> Board? {
            var board = self
            board.settle()
            guard !board.isImpossible else {
                return nil
            }
            let undecided = board.options
                .filter { _, shapes in
                    shapes.count > 1
                }
            let choice = undecided
                .min { first, second in
                    (first.value.count, first.key) < (second.value.count, second.key)
                }
            guard let choice else {
                return board
            }
            let shapesToTry = choice.value
                .sorted { first, second in
                    first.basePrintTime < second.basePrintTime
                }
            for shape in shapesToTry {
                var attempt = board
                attempt.keep([shape], at: choice.key)
                if let finished = attempt.completed() {
                    return finished
                }
            }
            return nil
        }

        /// The time to print every decided trace. A trace's base time is
        /// multiplied by 1, plus 1 for each tile above it, plus 1000 for each
        /// tile to its left.
        var printTime: Int {
            options
                .map { position, shapes in
                    guard shapes.count == 1, let shape = shapes.first else {
                        return 0
                    }
                    let positionFactor = 1 + position.y + 1000 * position.x
                    return shape.basePrintTime * positionFactor
                }
                .sum()
        }
    }

    /// Deduce what the neighbors alone settle, and print only those traces.
    func part1() async -> Int {
        var board = Board(sketch: sketch)
        board.fitToNeighbors()
        return board.printTime
    }

    /// Repair every trace so that they all form a single closed loop.
    func part2() async -> Int {
        let finished = Board(sketch: sketch).completed()
        return finished?.printTime ?? 0
    }
}

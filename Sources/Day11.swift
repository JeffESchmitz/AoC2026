//
// Advent of Code 2026 Day 11
//
// https://adventofcode.com/2026/day/11
//

import AoCTools

final class Day11: AdventOfCodeDay {
    let title = "Sprawling Warehouse"

    /// The item number of the hard copy of pi.
    private static let itemNumber = 2026

    /// The logistics software, one instruction per line.
    private let program: [Instruction]

    init(input: String) {
        program = input
            .lines
            .compactMap { line in
                Instruction(line)
            }
    }

    /// What an instruction does to the accumulator.
    private enum Operation {
        /// Adds a number to the accumulator.
        case add(Int)

        /// Replaces the accumulator with a number minus the accumulator.
        case subtractFrom(Int)

        /// Reads the five words of an instruction, such as `acc = acc + 5`.
        /// `nil` if they aren't one of the two instructions.
        init?(_ text: Substring) {
            let words = text.split(separator: " ")
            guard words.count == 5 else {
                return nil
            }
            if words[3] == "+", let number = Int(words[4]) {
                self = .add(number)
            } else if words[3] == "-", let number = Int(words[2]) {
                self = .subtractFrom(number)
            } else {
                return nil
            }
        }

        func applied(to accumulator: Int) -> Int {
            switch self {
            case .add(let number):
                accumulator + number
            case .subtractFrom(let number):
                number - accumulator
            }
        }

        /// The values that this operation turns into the values in `after`.
        /// Both operations can be undone, so it is one range of the same size.
        func valuesBefore(_ after: ClosedRange<Int>) -> ClosedRange<Int> {
            switch self {
            case .add(let number):
                (after.lowerBound - number)...(after.upperBound - number)
            case .subtractFrom(let number):
                (number - after.upperBound)...(number - after.lowerBound)
            }
        }
    }

    /// The test an instruction may carry. The instruction runs only when the
    /// accumulator passes it.
    private enum Condition {
        case below(Int)
        case above(Int)

        /// Reads the three words of a condition, such as `acc < 5`. `nil` if
        /// they aren't a condition.
        init?(_ text: Substring) {
            let words = text.split(separator: " ")
            guard words.count == 3, let limit = Int(words[2]) else {
                return nil
            }
            switch words[1] {
            case "<":
                self = .below(limit)
            case ">":
                self = .above(limit)
            default:
                return nil
            }
        }

        func holds(for accumulator: Int) -> Bool {
            switch self {
            case .below(let limit):
                accumulator < limit
            case .above(let limit):
                accumulator > limit
            }
        }

        /// The part of `values` that passes the condition. `nil` if none does.
        func passing(_ values: ClosedRange<Int>) -> ClosedRange<Int>? {
            switch self {
            case .below(let limit):
                values.lowerBound < limit ? values.lowerBound...min(values.upperBound, limit - 1) : nil
            case .above(let limit):
                values.upperBound > limit ? max(values.lowerBound, limit + 1)...values.upperBound : nil
            }
        }

        /// The part of `values` that doesn't pass the condition. `nil` if all of
        /// it passes.
        func failing(_ values: ClosedRange<Int>) -> ClosedRange<Int>? {
            switch self {
            case .below(let limit):
                values.upperBound >= limit ? max(values.lowerBound, limit)...values.upperBound : nil
            case .above(let limit):
                values.lowerBound <= limit ? values.lowerBound...min(values.upperBound, limit) : nil
            }
        }
    }

    /// One line of the software: an operation, and maybe a condition after
    /// the word "if".
    private struct Instruction {
        let operation: Operation
        let condition: Condition?

        /// `nil` for a line that isn't an instruction, such as a blank line.
        init?(_ line: String) {
            let parts = line.split(separator: " if ")
            guard let first = parts.first, let operation = Operation(first), parts.count <= 2 else {
                return nil
            }
            self.operation = operation
            if parts.count == 2 {
                guard let condition = Condition(parts[1]) else {
                    return nil
                }
                self.condition = condition
            } else {
                condition = nil
            }
        }

        /// The accumulator after this instruction. It is unchanged when the
        /// instruction has a condition that doesn't hold.
        func run(on accumulator: Int) -> Int {
            let shouldRun = condition?.holds(for: accumulator) ?? true
            return shouldRun ? operation.applied(to: accumulator) : accumulator
        }

        /// Every accumulator value that this instruction leaves somewhere in
        /// `after`. There are two ways to get there: the instruction ran and
        /// moved the value into `after`, or it was skipped and the value was
        /// in `after` already.
        func valuesBefore(_ after: ClosedRange<Int>) -> [ClosedRange<Int>] {
            let beforeRunning = operation.valuesBefore(after)
            guard let condition else {
                return [beforeRunning]
            }
            let ranOn = condition.passing(beforeRunning)
            let skipped = condition.failing(after)
            return [ranOn, skipped].compactMap(\.self)
        }
    }

    /// What the program leaves in the accumulator when it starts with `value`
    /// and runs every instruction from top to bottom.
    private func result(startingWith value: Int) -> Int {
        program.reduce(value) { accumulator, instruction in
            instruction.run(on: accumulator)
        }
    }

    /// Every starting value that the program turns into `result`.
    ///
    /// Works backward from the last instruction. Before each instruction, the
    /// values that still end on `result` are kept as ranges, so a long run of
    /// them costs no more than a single value.
    private func startingValues(endingOn result: Int) -> [ClosedRange<Int>] {
        program
            .reversed()
            .reduce([result...result]) { after, instruction in
                after
                    .flatMap { values in
                        instruction.valuesBefore(values)
                    }
                    .joiningNeighbors()
            }
    }

    /// The software gets an item number and reports a location ID.
    func part1() async -> Int {
        result(startingWith: Self.itemNumber)
    }

    /// The software gets a location ID and reports an item number. Counts the
    /// location IDs that report the hard copy of pi.
    func part2() async -> Int {
        startingValues(endingOn: Self.itemNumber)
            .map(\.count)
            .sum()
    }
}

extension [ClosedRange<Int>] {
    /// The same values in order, with ranges that touch or overlap joined
    /// into one.
    fileprivate func joiningNeighbors() -> [ClosedRange<Int>] {
        let inOrder = sorted { first, second in
            first.lowerBound < second.lowerBound
        }
        var joined: [ClosedRange<Int>] = []
        for range in inOrder {
            if let last = joined.last, range.lowerBound <= last.upperBound + 1 {
                joined[joined.count - 1] = last.lowerBound...Swift.max(last.upperBound, range.upperBound)
            } else {
                joined.append(range)
            }
        }
        return joined
    }
}

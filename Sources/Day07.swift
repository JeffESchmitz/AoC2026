//
// Advent of Code 2026 Day 7
//
// https://adventofcode.com/2026/day/7
//

import AoCTools

final class Day07: AdventOfCodeDay {
    let title = "Lava Flows"

    /// The solved equations, one per location they pin down or tie to others.
    private let solved: [String: Equation]

    init(input: String) {
        let equations = input
            .lines
            .compactMap { line in
                Equation(line: line)
            }
        solved = Self.solve(equations)
    }

    /// An exact fraction, kept in lowest terms with a positive denominator.
    private struct Fraction: Equatable, CustomStringConvertible {
        let numerator: Int
        let denominator: Int

        init(_ numerator: Int, over denominator: Int = 1) {
            let divisor = gcd(abs(numerator), abs(denominator))
            let sign = denominator < 0 ? -1 : 1
            self.numerator = sign * numerator / divisor
            self.denominator = sign * denominator / divisor
        }

        var isZero: Bool {
            numerator == 0
        }

        var description: String {
            denominator == 1 ? "\(numerator)" : "\(numerator)/\(denominator)"
        }

        static func + (lhs: Fraction, rhs: Fraction) -> Fraction {
            Fraction(lhs.numerator * rhs.denominator + rhs.numerator * lhs.denominator, over: lhs.denominator * rhs.denominator)
        }

        static func - (lhs: Fraction, rhs: Fraction) -> Fraction {
            lhs + Fraction(-rhs.numerator, over: rhs.denominator)
        }

        static func * (lhs: Fraction, rhs: Fraction) -> Fraction {
            Fraction(lhs.numerator * rhs.numerator, over: lhs.denominator * rhs.denominator)
        }

        static func / (lhs: Fraction, rhs: Fraction) -> Fraction {
            Fraction(lhs.numerator * rhs.denominator, over: lhs.denominator * rhs.numerator)
        }

        static func -= (lhs: inout Fraction, rhs: Fraction) {
            let difference = lhs - rhs
            lhs = difference
        }

        static func /= (lhs: inout Fraction, rhs: Fraction) {
            let quotient = lhs / rhs
            lhs = quotient
        }
    }

    /// One line of the instructions as an equation: named locations, each times
    /// a number, adding up to a fixed point.
    ///
    /// - `A is at 10,20` says `A = (10, 20)`.
    /// - `B is +17,-161 from A` says `B - A = (17, -161)`.
    /// - `C is between A and B` says `2C - A - B = (0, 0)`.
    private struct Equation {
        /// The number each named location is multiplied by. Zeros are left out.
        var terms: [String: Fraction]
        var x: Fraction
        var y: Fraction

        init(terms: [(name: String, times: Int)], equals point: Point) {
            let added = Dictionary(terms, uniquingKeysWith: +)
            self.terms = added
                .mapValues { times in
                    Fraction(times)
                }
                .filter { _, times in
                    !times.isZero
                }
            x = Fraction(point.x)
            y = Fraction(point.y)
        }

        /// Reads one line. Any line that isn't one of the three kinds gives `nil`.
        init?(line: String) {
            let words = line
                .split(separator: " ")
                .map(String.init)
            guard words.count >= 4, words[1] == "is" else {
                return nil
            }
            let name = words[0]
            let description = Array(words.dropFirst(2))  // the words after "NAME is"

            switch (description.count, description[0]) {
            case (2, "at"):
                guard let point = Self.point(from: description[1]) else {
                    return nil
                }
                self.init(terms: [(name, 1)], equals: point)
            case (4, "between"):
                self.init(terms: [(name, 2), (description[1], -1), (description[3], -1)], equals: .zero)
            case (3, let numbers):
                guard let step = Self.point(from: numbers) else {
                    return nil
                }
                self.init(terms: [(name, 1), (description[2], -1)], equals: step)
            default:
                return nil
            }
        }

        /// Reads a pair of numbers such as `123,456` or `+17,-161`.
        private static func point(from text: String) -> Point? {
            let numbers = text
                .split(separator: ",")
                .compactMap { number in
                    Int(number)
                }
            guard numbers.count == 2 else {
                return nil
            }
            return Point(numbers[0], numbers[1])
        }

        /// Takes `factor` times another equation away from this one.
        mutating func subtract(_ other: Equation, times factor: Fraction) {
            for (name, times) in other.terms {
                let left = (terms[name] ?? Fraction(0)) - factor * times
                terms[name] = left.isZero ? nil : left
            }
            x -= factor * other.x
            y -= factor * other.y
        }

        /// Divides every number in the equation by `divisor`.
        mutating func divide(by divisor: Fraction) {
            terms = terms
                .mapValues { times in
                    times / divisor
                }
            x /= divisor
            y /= divisor
        }
    }

    /// Solves all the equations together, the way you would by hand.
    ///
    /// Each equation in the result starts with one location, its lead, counted
    /// once, and no equation mentions another equation's lead. A new equation
    /// first has every known lead substituted out. Whatever is left gets a lead
    /// of its own, which is then substituted out of the older equations.
    ///
    /// A location is pinned down when its equation mentions nothing else.
    private static func solve(_ equations: [Equation]) -> [String: Equation] {
        var solved: [String: Equation] = [:]

        for var equation in equations {
            for (name, times) in equation.terms {
                guard let known = solved[name] else {
                    continue
                }
                equation.subtract(known, times: times)
            }
            guard let lead = equation.terms.keys.min(), let times = equation.terms[lead] else {
                continue  // this line said nothing new
            }
            equation.divide(by: times)

            for (name, older) in solved {
                guard let times = older.terms[lead] else {
                    continue
                }
                solved[name]?.subtract(equation, times: times)
            }
            solved[lead] = equation
        }
        return solved
    }

    /// A location's coordinates, written `x,y`. Empty when the instructions
    /// don't pin the location down.
    private func coordinates(of name: String) -> String {
        guard let equation = solved[name], equation.terms.count == 1 else {
            return ""
        }
        return "\(equation.x),\(equation.y)"
    }

    func part1() async -> String {
        coordinates(of: "SHOVEL")
    }

    func part2() async -> String {
        coordinates(of: "X")
    }
}

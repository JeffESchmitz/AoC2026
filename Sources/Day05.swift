//
// Advent of Code 2026 Day 5
//
// https://adventofcode.com/2026/day/5
//

import AoCTools

final class Day05: AdventOfCodeDay {
    let title = "Rhythmic Factory"

    /// The microwave's buttons, in the order they appear on the panel.
    private let buttons: [Button]

    init(input: String) {
        buttons = input
            .split(whereSeparator: \.isWhitespace)
            .compactMap { label in
                Button(label: label)
            }
    }

    /// One button on the fancy microwave. Pressing it turns the displayed value
    /// into a new one.
    private enum Button {
        case append(digits: String)
        case multiply(by: Int)
        case divide(by: Int)
        case replace(String, with: String)
        case octal
        case backspace

        /// Reads a label such as `[7]`, `[*11]`, `[/2]`, `[1->9]`, `[oct]` or `[bksp]`.
        /// Any other label gives `nil`.
        init?(label: Substring) {
            let name = label
                .dropFirst()
                .dropLast()
            let sign = name.first
            let numberAfterSign = Int(name.dropFirst())
            let swap = name.split(separator: "->")
            let isNumber = Int(name) != nil

            if name == "oct" {
                self = .octal
            } else if name == "bksp" {
                self = .backspace
            } else if swap.count == 2 {
                self = .replace(String(swap[0]), with: String(swap[1]))
            } else if sign == "*", let factor = numberAfterSign {
                self = .multiply(by: factor)
            } else if sign == "/", let divisor = numberAfterSign {
                self = .divide(by: divisor)
            } else if isNumber {
                self = .append(digits: String(name))
            } else {
                return nil
            }
        }

        /// The value on the screen after this button is pressed.
        func pressed(on value: Int) -> Int {
            let screen = String(value)

            switch self {
            case .append(let digits):
                let isBlank = value == 0
                let shown = isBlank ? digits : screen + digits
                return Self.value(showing: shown)
            case .multiply(let factor):
                return value * factor
            case .divide(let divisor):
                return value / divisor
            case .replace(let old, let new):
                return Self.value(showing: screen.replacing(old, with: new))
            case .octal:
                return Self.value(showing: String(value, radix: 8))
            case .backspace:
                return Self.value(showing: screen.dropLast())
            }
        }

        /// The number a row of digits stands for. An empty screen shows 0.
        private static func value(showing digits: some StringProtocol) -> Int {
            Int(digits) ?? 0
        }
    }

    /// Every value the screen can show, starting from 0. Each round presses every
    /// button on the values found in the round before, and keeps only the values
    /// that are new. It stops when the presses run out or a round finds nothing new.
    ///
    /// A press whose result is above `largest` does nothing. That leaves a value
    /// already reached, so such results are simply dropped.
    private func reachableValues(withAtMost presses: Int = .max, showingAtMost largest: Int = .max) -> Set<Int> {
        var reached: Set<Int> = [0]
        var newest: Set<Int> = [0]
        var pressesLeft = presses

        while pressesLeft > 0 && !newest.isEmpty {
            let pressed = newest
                .flatMap { value in
                    buttons.map { button in
                        button.pressed(on: value)
                    }
                }
                .filter { result in
                    result <= largest
                }
            newest = Set(pressed).subtracting(reached)
            reached.formUnion(newest)
            pressesLeft -= 1
        }
        return reached
    }

    func part1() async -> Int {
        reachableValues(withAtMost: 3)
            .sum()
    }

    /// Any number of presses, on a screen that shows at most four digits.
    func part2() async -> Int {
        reachableValues(showingAtMost: 9999)
            .sum()
    }
}

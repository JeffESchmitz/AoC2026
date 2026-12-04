//
// Advent of Code 2026 Day 4
//
// https://adventofcode.com/2026/day/4
//

import AoCTools

final class Day04: AdventOfCodeDay {
    let title = "Perilous Pier"

    /// Each barcode as an array of colors; "?" means unreadable.
    private let barcodes: [[Character]]

    init(input: String) {
        barcodes = input
            .lines
            .map(Array.init)
    }

    /// Is there an instruction list of this length that prints the barcode?
    ///
    /// Treat the list as unknowns A, B, C... The printer repeats them, so the
    /// unknown over spot `i` is number `i % length`. Each visible letter is an
    /// equation such as "A = o". A "?" gives no equation. A list exists unless
    /// some unknown is told to be two different colors.
    private static func hasList(ofLength length: Int, for barcode: [Character]) -> Bool {
        // Notes on the unknowns. They all start blank: A = nil, B = nil, ...
        var unknowns = [Character?](repeating: nil, count: length)

        for (spot, letter) in barcode.enumerated() where letter != "?" {
            let unknown = spot % length
            if let color = unknowns[unknown], color != letter {
                return false  // contradiction, such as D = v and D = y
            }
            unknowns[unknown] = letter  // write down the equation, such as A = o
        }
        return true  // no contradictions, so a list exists
    }

    /// The smallest list length that has a solution. A list as long as the
    /// barcode always has one, so the search always ends.
    private static func cost(of barcode: [Character]) -> Int {
        (1...barcode.count)
            .first { length in
                hasList(ofLength: length, for: barcode)
            }
            ?? barcode.count
    }

    func part1() async -> Int {
        barcodes
            .map(Self.cost)
            .sum()
    }

    /// The line breaks were a mistake: the whole document is one long barcode.
    func part2() async -> Int {
        Self.cost(of: barcodes.flatMap(\.self))
    }
}

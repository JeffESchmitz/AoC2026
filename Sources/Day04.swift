//
// Advent of Code 2026 Day 4
//
// https://adventofcode.com/2026/day/4
//

import AoCTools

final class Day04: AdventOfCodeDay {
    let title = "Perilous Pier"

    /// One barcode per line of the document.
    private let barcodes: [Barcode]

    init(input: String) {
        barcodes = input
            .lines
            .map { line in
                Barcode(spots: Array(line))
            }
    }

    /// A row of spots to print. Each spot holds a color letter, or "?" where the
    /// color can't be read.
    private struct Barcode {
        private static let unreadable: Character = "?"

        let spots: [Character]

        /// Whether some instruction list of this length prints the barcode.
        ///
        /// Treat the list as unknowns A, B, C... The printer repeats them, so the
        /// unknown that prints spot `i` is number `i % length`. Each readable spot
        /// is an equation such as "A = o". An unreadable spot gives no equation.
        /// A list exists unless some unknown is told to be two different colors.
        private func canBePrinted(byListOfLength length: Int) -> Bool {
            // Notes on the unknowns. They all start blank: A = nil, B = nil, ...
            var colorOfUnknown = [Character?](repeating: nil, count: length)

            for (spot, color) in spots.enumerated() where color != Self.unreadable {
                let unknown = spot % length
                switch colorOfUnknown[unknown] {
                case nil:
                    colorOfUnknown[unknown] = color  // a new equation, such as A = o
                case color:
                    continue  // the same equation again
                default:
                    return false  // a contradiction, such as D = v and D = y
                }
            }
            return true  // no contradictions, so a list exists
        }

        /// The length of the shortest instruction list that prints the barcode.
        ///
        /// A list as long as the barcode always works, because each unknown then
        /// prints a single spot. So only the shorter lengths need trying.
        ///
        /// - Complexity: O(*n*²) for *n* spots, when no short list works.
        var fewestInstructions: Int {
            guard !spots.isEmpty else {
                return 0  // nothing to print
            }
            let shorterLength = (1..<spots.count)
                .first { length in
                    canBePrinted(byListOfLength: length)
                }
            return shorterLength ?? spots.count
        }
    }

    func part1() async -> Int {
        barcodes
            .map(\.fewestInstructions)
            .sum()
    }

    /// The line breaks were a mistake: the whole document is one long barcode.
    func part2() async -> Int {
        let everySpot = barcodes.flatMap(\.spots)
        let wholeDocument = Barcode(spots: everySpot)
        return wholeDocument.fewestInstructions
    }
}

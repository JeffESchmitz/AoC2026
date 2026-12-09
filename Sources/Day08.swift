//
// Advent of Code 2026 Day 8
//
// https://adventofcode.com/2026/day/8
//

import AoCTools

final class Day08: AdventOfCodeDay {
    let title = "Word Pass"

    /// The letters the string starts with.
    private let seed: [Character]

    /// Where the password starts, counting the first letter as 1, and how long it is.
    private let passwordStart: Int
    private let passwordLength: Int

    init(input: String) {
        // Three labeled lines: the seed, where the password starts, and how long it is.
        // Only the seed's letters and the two numbers are read, not the labels.
        let seedWord = input
            .lines
            .first?
            .split(separator: " ")
            .last
        let numbers = input.fastIntegers()

        seed = Array(seedWord ?? "")
        passwordStart = numbers.first ?? 1
        passwordLength = numbers.dropFirst().first ?? 0
    }

    /// The step that wrote the letter `offset` places past the end of the seed.
    ///
    /// Step N adds N letters, so steps 1 through N add N(N+1)/2 letters between
    /// them. The answer is the first step whose total goes past `offset`. A
    /// square root gives a close guess, and the two loops settle it exactly.
    private static func step(writing offset: Int) -> Int {
        var step = Int(Double(2 * offset).squareRoot())
        while step * (step + 1) / 2 <= offset {
            step += 1
        }
        while step * (step - 1) / 2 > offset {
            step -= 1
        }
        return step
    }

    /// The letter at a position in the extended string, counting from 0.
    ///
    /// The string is never built. A letter past the seed was copied there by
    /// some step from an earlier position, so the position is traced back, copy
    /// by copy, until it lands inside the seed.
    ///
    /// Step N copies the N letters at positions N-1 through 2N-2 in reverse, so
    /// the letter `place` places into what it wrote came from position 2N-2-place.
    private func letter(at position: Int) -> Character {
        var position = position

        while position >= seed.count {
            let offset = position - seed.count
            let step = Self.step(writing: offset)
            let firstOffsetOfStep = step * (step - 1) / 2
            let place = offset - firstOffsetOfStep
            position = 2 * step - 2 - place
        }
        return seed[position]
    }

    /// The password that starts at the `start`th letter, counting from 1.
    private func password(startingAt start: Int) -> String {
        // With a seed of one letter, step 2 would need letters that don't exist yet.
        guard seed.count >= 2 else {
            return ""
        }
        let firstPosition = start - 1
        let letters = (0..<passwordLength)
            .map { place in
                letter(at: firstPosition + place)
            }
        return String(letters)
    }

    func part1() async -> String {
        password(startingAt: passwordStart)
    }

    /// The same password, 100,000,000,000,000 letters further along.
    func part2() async -> String {
        password(startingAt: passwordStart + 100_000_000_000_000)
    }
}

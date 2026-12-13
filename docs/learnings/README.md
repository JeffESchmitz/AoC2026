# Advent of Code 2026 Learning Log

Keep one short note per day when there’s a lesson worth reusing. Record the clue that suggested the approach, the representation that made it simpler, and the check that caught a mistake. Add a Swift or AoCTools technique when it helped.

Use the [note template](TEMPLATE.md) when useful. Write what actually happened, including how much help you used, checks and skips, and open questions. A copied lesson from another year does not establish completion of a 2026 puzzle.

| Day | Pattern to recognize next time |
| --- | --- |
| [1 · Dusty Shed](day01.md) | "Most common" or "least common" means count, then rank. A "top N" choice needs a sort before the select. |
| [2 · Fulminating Farmland](day02.md) | Positions on a ring mean modular arithmetic; shift before the `%` when a full lap must not count as zero. Trace a greedy rule on a tiny case, because it may just be a sort. |
| [3 · Foggy Forest](day03.md) | For shapes at any rotation, a pair of points is one side and a quarter turn gives the rest. Keep one side direction so each shape counts once, and check whether Part 1 is a filter on Part 2. |
| [4 · Perilous Pier](day04.md) | A pattern that repeats means spots a period apart must agree. Name the pattern's parts as unknowns, let the known values write equations, and look for a contradiction instead of building the answer. When a puzzle won't come into focus, write the brute force first. |
| [5 · Rhythmic Factory](day05.md) | "Every number reachable" means a search over states with a set of what has been seen. A press limit is a number of rounds; no limit means run until a round finds nothing new. A move that does nothing can be dropped. |
| [6 · Obscured Airfield](day06.md) | A grid given only as connections can be rebuilt from step counts: corners have two wires, and distances from two neighboring corners give each light a column and a row. An unknown orientation is one of eight turns and flips. |
| [7 · Lava Flows](day07.md) | When a value can't be reached by following rules one at a time, treat every rule as an equation and solve them together. Use exact fractions as soon as halves appear. |
| [8 · Word Pass](day08.md) | A string that grows by copying parts of itself, plus a position too large to build, means mapping the position back to where it was copied from. When step N adds N things, the totals are N(N+1)/2. |
| [9 · Peaceful Parlor](day09.md) | "Deduce as much as you can" means a set of options per cell, shrunk until nothing changes. A rule about the whole board needs its own check, and a search once deduction stalls. |
| [10 · Icy Expanse](day10.md) | Several things moved by one shared sequence means searching over all their positions together. When that is too big, guide the search with an estimate from smaller groups that can never be too high. |
| [11 · Sprawling Warehouse](day11.md) | "How many inputs give this output" with steps that can be undone means working backward from the output, with ranges in place of single values. |
| [12 · Unfathomable Workshop](day12.md) | A map built from copies of itself, and far too big to build, means finding what one piece looks like from the outside and working that out one size at a time. |

For recall, choose one completed lesson and try a small variation from [practice sessions](../practice.md). The [documentation map](../README.md) points to coaching, debugging, and prompts.

# Advent of Code 2026 Learning Log

Keep one short note per day when there’s a lesson worth reusing. Record the clue that suggested the approach, the representation that made it simpler, and the check that caught a mistake. Add a Swift or AoCTools technique when it helped.

Use the [note template](TEMPLATE.md) when useful. Write what actually happened, including how much help you used, checks and skips, and open questions. A copied lesson from another year does not establish completion of a 2026 puzzle.

| Day | Pattern to recognize next time |
| --- | --- |
| [1 · Dusty Shed](day01.md) | "Most common" or "least common" means count, then rank. A "top N" choice needs a sort before the select. |
| [2 · Fulminating Farmland](day02.md) | Positions on a ring mean modular arithmetic; shift before the `%` when a full lap must not count as zero. Trace a greedy rule on a tiny case, because it may just be a sort. |

For recall, choose one completed lesson and try a small variation from [practice sessions](../practice.md). The [documentation map](../README.md) points to coaching, debugging, and prompts.

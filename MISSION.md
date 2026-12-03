# Mission: Solve Advent of Code in Gleam

## Why
Metru wants to solve Advent of Code 2026 in Gleam, using the puzzles as deliberate practice for functional programming on the BEAM. The immediate goal is Day 3: count axis-aligned squares in a tree map.

## Success looks like
- Solve 2026 Day 3 part 1 in Gleam without copying a full solution.
- Explain why a set of points fits this puzzle better than a 2D array.
- Use `list.combination_pairs`, `set.contains`, `list.group`, and `list.fold` without looking them up.
- Recognize the same grid and pair-enumeration patterns in later AoC puzzles.

## Constraints
- One puzzle at a time. The user writes the solution.
- Prefers terse, next-step coaching in chat.
- Learning happens inside the existing `advent` repo, Gleam target Erlang.

## Out of scope
- Learning the whole Gleam language before solving.
- Alternative languages for this puzzle.
- Tilted squares. The examples confirm this puzzle counts axis-aligned squares only.

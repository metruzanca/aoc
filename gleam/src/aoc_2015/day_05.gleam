import gleam/bool
import gleam/dict
import gleam/function
import gleam/list
import gleam/option.{None, Some}
import gleam/string

pub fn parse(input: String) {
  let input = string.trim(input)
  input |> string.split("\n") |> list.map(string.to_graphemes)
}

fn count_vowels(chars: List(String)) {
  use acc, cur <- list.fold(chars, 0)
  case cur {
    "a" | "e" | "i" | "o" | "u" -> acc + 1
    _ -> acc
  }
}

const bad_substrings = [#("a", "b"), #("c", "d"), #("p", "q"), #("x", "y")]

fn has_bad_pair(pair: #(String, String)) {
  use sub <- list.any(bad_substrings)
  sub.0 == pair.0 && sub.1 == pair.1
}

fn has_invalid_pairs(chars: List(String)) {
  let windows = list.window_by_2(chars)
  use acc, pair <- list.fold_until(windows, True)

  use <- bool.guard(has_bad_pair(pair), list.Stop(True))
  use <- bool.guard(pair.0 == pair.1, list.Continue(False))

  // Continue until we find a matching pair (if it exists)
  list.Continue(acc)
}

pub fn part1(input: List(List(String))) {
  use acc, chars <- list.fold(input, 0)
  // Doing it in 2 passes for simplicity
  use <- bool.guard(count_vowels(chars) < 3, acc)
  use <- bool.guard(has_invalid_pairs(chars), acc)

  acc + 1
}

fn find_pairs(
  acc: dict.Dict(#(String, String), List(Int)),
  pair: #(Char, Char),
) {
  let key = #(pair.0.letter, pair.1.letter)
  use opt <- dict.upsert(acc, key)
  case opt {
    Some(value) -> [pair.0.index, ..value]
    None -> [pair.0.index]
  }
}

fn permutations(items: List(Int)) -> List(#(Int, Int)) {
  use acc, item1 <- list.fold(items, [])
  use acc, item2 <- list.fold(items, acc)
  case item1 >= item2 {
    True -> acc
    False -> [#(item1, item2), ..acc]
  }
}

fn has_non_overlapping(list: List(Int)) {
  let pairs = permutations(list)
  use acc, pair <- list.fold_until(pairs, False)

  case pair.1 - pair.0 > 1 {
    True -> list.Stop(True)
    False -> list.Continue(acc)
  }
}

type Char {
  Char(letter: String, index: Int)
}

fn missing_twice_appearing_pair(chars: List(String)) {
  chars
  |> list.index_map(fn(letter, index) { Char(letter, index) })
  |> list.window_by_2
  |> list.fold(dict.new(), find_pairs)
  |> dict.map_values(fn(_, values) { list.reverse(values) })
  |> dict.values
  |> list.map(has_non_overlapping)
  |> list.all(fn(x) { !x })
}

fn missing_repeating_with_separator(chars: List(String)) {
  chars
  |> list.window(3)
  |> list.fold_until(True, fn(acc, cur) {
    case cur {
      [] -> list.Stop(True)
      [a, _, b] if a == b -> list.Stop(False)
      [_, ..] -> list.Continue(acc)
    }
  })
}

pub fn part2(input: List(List(String))) {
  use acc, chars <- list.fold(input, 0)

  use <- bool.guard(missing_twice_appearing_pair(chars), acc)
  use <- bool.guard(missing_repeating_with_separator(chars), acc)

  acc + 1
}

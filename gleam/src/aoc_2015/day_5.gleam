import gleam/bool
import gleam/dict
import gleam/list
import gleam/option.{None, Some}
import gleam/result
import gleam/string

pub fn parse(input: String) {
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

  // Stop early, we found bad pair. Its a bad word
  use <- bool.guard(has_bad_pair(pair), list.Stop(True))
  // Stop early, we found at least one matching pair. Its a good word
  use <- bool.guard(pair.0 == pair.1, list.Continue(False))

  // Continue until we find a matching pair (if it exists)
  list.Continue(acc)
}

pub fn pt_1(input: List(List(String))) {
  use acc, chars <- list.fold(input, 0)
  // Doing it in 2 passes for simplicity
  use <- bool.guard(count_vowels(chars) < 3, acc)
  use <- bool.guard(has_invalid_pairs(chars), acc)

  acc + 1
}

fn count_pair_occourance(acc, win) {
  use opt <- dict.upsert(acc, win)
  case opt {
    Some(value) -> value + 1
    None -> 1
  }
}

fn has_twice_appering_pair(chars: List(String)) {
  chars
  |> list.window_by_2
  |> list.fold(dict.new(), count_pair_occourance)
  |> dict.to_list
  |> list.find(fn(item) { item.1 > 2 })
  |> result.is_ok
}

fn has_repeating_with_separator(chars: List(String)) {
  chars
  |> list.window(3)
  |> list.fold_until(False, fn(acc, cur) {
    case cur {
      [] -> list.Stop(False)
      [a, _, b] if a == b -> list.Stop(True)
      [_, ..] -> list.Continue(acc)
    }
  })
}

// submitted 569 but its too high

pub fn pt_2(input: List(List(String))) {
  use acc, chars <- list.fold(input, 0)

  use <- bool.guard(has_twice_appering_pair(chars), acc)
  use <- bool.guard(has_repeating_with_separator(chars), acc)

  acc + 1
}

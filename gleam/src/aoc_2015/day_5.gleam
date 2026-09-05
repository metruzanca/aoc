import gleam/bool
import gleam/list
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

fn has_valid_pairs(chars: List(String)) {
  let windows = list.window_by_2(chars)
  use acc, pair <- list.fold_until(windows, False)

  // Stop early, we found bad pair. Its a bad word
  use <- bool.guard(has_bad_pair(pair), list.Stop(False))
  // Stop early, we found at least one matching pair. Its a good word
  use <- bool.guard(pair.0 == pair.1, list.Continue(True))

  // Continue until we find a matching pair (if it exists)
  list.Continue(acc)
}

pub fn pt_1(input: List(List(String))) {
  use acc, chars <- list.fold(input, 0)
  // Doing it in 2 passes for simplicity
  use <- bool.guard(count_vowels(chars) < 3, acc)
  // Second pass, list.window size 2 thru the string and check for 2 & 3
  use <- bool.guard(!has_valid_pairs(chars), acc)

  acc + 1
}

// submitted 248, but its too high

pub fn pt_2(input: List(List(String))) {
  todo as "part 2 not implemented"
}

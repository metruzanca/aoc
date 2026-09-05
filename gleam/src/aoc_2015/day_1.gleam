import gleam/list
import gleam/string
import utils/quick

pub fn parse(input: String) {
  string.to_graphemes(input)
}

fn char_to_int(c: String) {
  case c {
    "(" -> 1
    ")" -> -1
    _ -> 0
  }
}

// Starting at 0, find the floor santa is on
pub fn pt_1(input: List(String)) {
  // input
  // |> list.map(char_to_int)
  // |> list.fold(0, fn(acc, x) { acc + x })

  use acc, c <- list.fold(input, 0)
  let x = char_to_int(c)
  acc + x
}

// Starting at 0, find the char when santa enters the basement (-1)
pub fn pt_2(input: List(String)) {
  // In imperative, pointer to keep track of floor, then when floor = -1 return index of char + 1.
  // In gleam this is closest to "find"
  input
  |> find_basement(0, 0)
  |> quick.unwrap
}

fn find_basement(chars: List(String), floor: Int, index: Int) {
  case chars {
    [] -> Error(Nil)
    [c, ..rest] -> {
      let new_floor = floor + char_to_int(c)
      case new_floor == -1 {
        // problem wants 1-based index
        True -> Ok(index + 1)
        False -> find_basement(rest, new_floor, index + 1)
      }
    }
  }
}

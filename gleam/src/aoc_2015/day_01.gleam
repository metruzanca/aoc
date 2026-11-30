import gleam/list
import gleam/string
import utils/quick

pub fn parse(input: String) {
  let input = string.trim(input)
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
pub fn part1(input: List(String)) {
  use acc, c <- list.fold(input, 0)
  let x = char_to_int(c)
  acc + x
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

// Starting at 0, find the char when santa enters the basement (-1)
pub fn part2(input: List(String)) {
  input
  |> find_basement(0, 0)
  |> quick.unwrap
}

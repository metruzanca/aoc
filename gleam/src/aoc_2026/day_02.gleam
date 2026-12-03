import gleam/int
import gleam/list
import gleam/string

// order: roygbv
// program: obbvb // 1 3 6 1 5 = 16

// r -> o 2 - 1
// o -> b 5 - 2

fn letter_to_number(letter: String) {
  case letter {
    "r" -> 0
    "o" -> 1
    "y" -> 2
    "g" -> 3
    "b" -> 4
    "v" -> 5
    _ -> -1
  }
}

// pub type Robot {
//   Robot(distance: Int, position: Int)
// }

fn solve(program: List(Int)) {
  use current, target <- list.fold(program, 0)
  let step = case { target - current % 6 + 6 } % 6 {
    // same color: next waypoint is 6 ahead, not 0
    0 -> 6
    n -> n
  }

  echo current + step
}

pub fn part1(input: String) {
  input
  |> string.split("")
  |> list.map(letter_to_number)
  |> solve
}

pub fn part2(_input: String) {
  0
}

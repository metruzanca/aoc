import gleam/int
import gleam/list
import gleam/order
import gleam/string

fn letter_to_number(letter: String) {
  case letter {
    "o" -> 1
    "y" -> 2
    "g" -> 3
    "b" -> 4
    "v" -> 5
    "r" -> 6
    _ -> -1
  }
}

fn run_robot_program(program: List(Int)) {
  use current, target <- list.fold(program, 0)
  let step = case { target - current % 6 + 6 } % 6 {
    0 -> 6
    n -> n
  }

  current + step
}

pub fn part1(input: String) {
  input
  |> string.split("")
  |> list.map(letter_to_number)
  |> run_robot_program
}

pub fn part2(input: String) {
  input
  |> string.split("")
  |> list.map(letter_to_number)
  |> list.sort(order.reverse(int.compare))
  |> run_robot_program
}

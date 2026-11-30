import gleam/int
import gleam/list
import gleam/string
import utils/quick

pub type Item {
  Item(l: Int, w: Int, h: Int)
}

pub fn parse(input: String) {
  let input = string.trim(input)
  use line <- list.map(string.split(input, "\n"))
  let assert Ok(#(l, rest)) = string.split_once(line, "x")
  let assert Ok(#(w, h)) = string.split_once(rest, "x")

  Item(l: quick.int(l), w: quick.int(w), h: quick.int(h))
}

fn surface_area(item: Item) {
  let side1 = 2 * item.l * item.w
  let side2 = 2 * item.w * item.h
  let side3 = 2 * item.h * item.l

  side1 + side2 + side3
}

fn min_side(item: Item) {
  let side1 = item.l * item.w
  let side2 = item.w * item.h
  let side3 = item.h * item.l

  side1
  |> int.min(side2)
  |> int.min(side3)
}

fn min_perimeter(item: Item) {
  let side1 = item.l * 2 + item.w * 2
  let side2 = item.w * 2 + item.h * 2
  let side3 = item.h * 2 + item.l * 2

  side1
  |> int.min(side2)
  |> int.min(side3)
}

// Calculate wrapping paper size
pub fn part1(input: List(Item)) {
  use acc, item <- list.fold(input, 0)

  acc + surface_area(item) + min_side(item)
}

fn item_volume(item: Item) {
  item.l * item.w * item.h
}

// 3944695 is too high

// Calculate Ribbon size
pub fn part2(input: List(Item)) {
  use acc, item <- list.fold(input, 0)

  acc + min_perimeter(item) + item_volume(item)
}

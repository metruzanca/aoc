import gleam/dict
import gleam/int
import gleam/list
import gleam/option
import gleam/order
import gleam/pair
import gleam/string
import utils/quick

fn count(boxes: List(Int)) {
  use counts, box <- list.fold(boxes, dict.new())
  use result <- dict.upsert(counts, box)
  option.unwrap(result, 0) + 1
}

fn by_count(a: #(Int, Int), b: #(Int, Int)) -> order.Order {
  int.compare(b.1, a.1)
}

fn solve(
  boxes: String,
  by: fn(#(Int, Int), #(Int, Int)) -> order.Order,
) -> Int {
  boxes
  |> string.split("\n")
  |> list.map(quick.int)
  |> count
  |> dict.to_list
  |> list.sort(by)
  |> list.take(3)
  |> list.map(pair.first)
  |> int.product
}

pub fn part1(input: String) -> Int {
  solve(input, by_count)
}

pub fn part2(input: String) -> Int {
  solve(input, order.reverse(by_count))
}

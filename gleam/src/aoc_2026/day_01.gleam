import gleam/dict
import gleam/int
import gleam/list
import gleam/option
import gleam/order
import gleam/string
import utils/quick

pub fn parse(input: String) -> List(Int) {
  input
  |> string.split("\n")
  |> list.map(quick.int)
}

fn count(boxes: List(Int)) {
  use counts, box <- list.fold(boxes, dict.new())
  use result <- dict.upsert(counts, box)
  option.unwrap(result, 0) + 1
}

fn by_count(a: #(Int, Int), b: #(Int, Int)) -> order.Order {
  int.compare(b.1, a.1)
}

fn solve(
  boxes: List(Int),
  by: fn(#(Int, Int), #(Int, Int)) -> order.Order,
) -> Int {
  boxes
  |> count
  |> dict.to_list
  |> list.sort(by)
  |> list.take(3)
  |> list.fold(1, fn(acc, cur) { acc * cur.0 })
}

pub fn part1(input: List(Int)) -> Int {
  solve(input, by_count)
}

pub fn part2(input: List(Int)) -> Int {
  solve(input, order.reverse(by_count))
}

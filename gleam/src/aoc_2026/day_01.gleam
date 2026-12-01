import gleam/dict
import gleam/function
import gleam/int
import gleam/list
import gleam/order
import gleam/pair
import gleam/string

fn by_count(a: #(Int, Int), b: #(Int, Int)) {
  int.compare(b.1, a.1)
}

fn solve(input: String, sort) {
  input
  |> string.split("\n")
  |> list.filter_map(int.parse)
  |> list.group(function.identity)
  |> dict.map_values(fn(_, same) { list.length(same) })
  |> dict.to_list
  |> list.sort(sort)
  |> list.take(3)
  |> list.map(pair.first)
  |> int.product
}

pub fn part1(input: String) {
  solve(input, by_count)
}

pub fn part2(input: String) {
  solve(input, order.reverse(by_count))
}

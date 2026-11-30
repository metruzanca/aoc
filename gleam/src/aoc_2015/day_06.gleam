import gleam/list
import gleam/string
import utils/bitwise
import utils/grid.{type Point, str_to_point}
import utils/quick

pub type Changes {
  LightsOn(from: Point, to: Point)
  LightsOff(from: Point, to: Point)
  Toggle(from: Point, to: Point)
}

pub fn parse(input: String) {
  let input = string.trim(input)
  input
  |> string.split("\n")
  |> list.filter(fn(s) { string.length(s) > 0 })
  |> list.map(fn(item) {
    case string.split(item, " ") {
      ["turn", "on", start, "through", end] ->
        Ok(LightsOn(str_to_point(start), str_to_point(end)))
      ["turn", "off", start, "through", end] ->
        Ok(LightsOff(str_to_point(start), str_to_point(end)))
      ["toggle", start, "through", end] ->
        Ok(Toggle(str_to_point(start), str_to_point(end)))
      [] -> Error("Empty list")
      [_, ..] -> Error("Failed to Pattern match")
    }
  })
  |> list.map(quick.unwrap)
}

fn create_grid() {
  let size = 1000
  list.repeat(<<0:size(size)>>, size)
}

fn count_lights(lights: List(BitArray)) {
  use acc, row <- list.fold(lights, 0)
  acc + bitwise.count_bits(row)
}

fn flip_lights(lights: List(BitArray), changes: List(Changes)) {
  use lights, change <- list.fold(changes, lights)

  todo
}

// Two ideas:
// - naive: dict(Point(), Bool)
// - probably best learning: bit array?
pub fn part1(input: List(Changes)) {
  create_grid()
  |> flip_lights(input)
  |> count_lights
}

pub fn part2(input: List(Changes)) {
  todo as "part 2 not implemented"
}

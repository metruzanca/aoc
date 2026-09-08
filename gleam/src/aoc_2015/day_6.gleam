import gleam/list
import gleam/string
import utils/grid.{type Point, str_to_point}
import utils/quick

pub type Instruction {
  LightsOn(from: Point, to: Point)
  LightsOff(from: Point, to: Point)
  Toggle(from: Point, to: Point)
}

pub fn parse(input: String) {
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

pub fn pt_1(input: List(Instruction)) {
  input
  |> echo
}

pub fn pt_2(input: List(Instruction)) {
  todo as "part 2 not implemented"
}

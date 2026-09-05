import gleam/dict.{type Dict}
import gleam/list
import gleam/option.{None, Some}
import gleam/string
import utils/grid.{type Point, Point}

pub fn parse(input: String) {
  use char <- list.map(string.to_graphemes(input))

  case char {
    "^" -> grid.north
    ">" -> grid.east
    "<" -> grid.west
    "v" -> grid.south
    _ -> panic as "Input has invalid characters!"
  }
}

type State {
  State(houses: Dict(Point, Int), pos: Point)
}

fn visit_house(state: State, direction: grid.Point) -> State {
  let new_pos = Point(state.pos.x + direction.x, state.pos.y + direction.y)

  let houses =
    dict.upsert(state.houses, new_pos, fn(opt) {
      case opt {
        Some(value) -> value + 1
        None -> 1
      }
    })

  State(houses, pos: new_pos)
}

pub fn pt_1(input: List(grid.Point)) {
  // dict for coordinates as key with count of visits
  // store current position.

  let initial_state = State(houses: dict.new(), pos: Point(0, 0))

  let state = list.fold(input, initial_state, visit_house)

  // return count dict values
  use acc, _k, _v <- dict.fold(state.houses, 0)

  acc + 1
}

pub fn pt_2(input: List(grid.Point)) {
  todo as "part 2 not implemented"
}

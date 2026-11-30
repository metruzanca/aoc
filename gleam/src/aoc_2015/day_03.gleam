import gleam/dict.{type Dict}
import gleam/list
import gleam/option.{None, Some}
import gleam/string
import utils/grid.{type Point, Point}

pub fn parse(input: String) {
  let input = string.trim(input)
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
  State(houses: Dict(Point, Int), pos: List(#(Int, Point)))
}

fn visit_house(state: State, direction: grid.Point, key: Int) -> State {
  let assert Ok(santa) = list.key_find(state.pos, key)
  let new_pos = Point(santa.x + direction.x, santa.y + direction.y)

  let houses =
    dict.upsert(state.houses, new_pos, fn(opt) {
      case opt {
        Some(value) -> value + 1
        None -> 1
      }
    })

  State(houses, pos: list.key_set(state.pos, key, new_pos))
}

fn visit_santa(acc, item) {
  visit_house(acc, item, 0)
}

const santa = #(0, Point(0, 0))

pub fn part1(input: List(grid.Point)) {
  // dict for coordinates as key with count of visits
  // store current position.
  let initial_state = State(houses: dict.new(), pos: [santa])
  let state = list.fold(input, initial_state, visit_santa)
  dict.fold(state.houses, 0, fn(acc, _k, _v) { acc + 1 })
}

fn visit_house_coop(state: State, direction: grid.Point, index: Int) {
  visit_house(state, direction, index % 2)
}

const robo_santa = #(1, Point(0, 0))

pub fn part2(input: List(grid.Point)) {
  let initial_state = State(houses: dict.new(), pos: [santa, robo_santa])
  let state = list.index_fold(input, initial_state, visit_house_coop)
  dict.fold(state.houses, 0, fn(acc, _k, _v) { acc + 1 })
}

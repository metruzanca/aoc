import gleam/int
import gleam/string
import utils/md5

pub fn parse(input: String) -> String {
  string.trim(input)
}

fn mine_inner(key: String, prefix: String, index: Int) {
  let hash = md5.md5(key <> int.to_string(index))

  case string.starts_with(hash, prefix) {
    True -> index
    False -> mine_inner(key, prefix, index + 1)
  }
}

fn mine(key: String, prefix: String) {
  mine_inner(key, prefix, 0)
}

pub fn part1(input: String) {
  mine(input, "00000")
}

pub fn part2(input: String) {
  mine(input, "000000")
}

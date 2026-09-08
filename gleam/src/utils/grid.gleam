/// Using a Dictionary as a lookup table for data.
/// This is much better in FP, since indexing into arrays is a big anti-pattern in gleam.
///
/// Functionally, its not different than a 2d array.
import gleam/dict.{type Dict}
import gleam/string
import utils/quick

/// Direction can represented as a Point, which is convenient for incrementing coords
pub type Point {
  Point(x: Int, y: Int)
}

pub const north = Point(1, 0)

pub const south = Point(-1, 0)

pub const east = Point(0, 1)

pub const west = Point(0, -1)

pub const north_east = Point(1, 1)

pub const north_west = Point(1, -1)

pub const south_east = Point(-1, 1)

pub const south_west = Point(-1, -1)

pub type Grid(data) =
  Dict(Point, data)

/// Converts a comma separated point string into a point
///
/// Example:
/// `"0,0" -> Point(0, 0)`
pub fn str_to_point(str: String) {
  let assert Ok(point) = case string.split(str, ",") {
    [x1, y1] -> Ok(Point(quick.int(x1), quick.int(y1)))
    [] -> Error("Empty point string")
    [_, ..] -> Error("Invalid point string")
  }

  point
}

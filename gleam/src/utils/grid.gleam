/// Using a Dictionary as a lookup table for data.
/// This is much better in FP, since indexing into arrays is a big anti-pattern in gleam.
///
/// Functionally, its not different than a 2d array.
import gleam/dict.{type Dict}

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

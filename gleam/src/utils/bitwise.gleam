pub fn count_bits(arr: BitArray) -> Int {
  case arr {
    <<>> -> 0
    <<bit:1, rest:bits>> -> bit + count_bits(rest)
    _ -> 0
  }
}

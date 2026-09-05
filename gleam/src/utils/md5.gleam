import gleam/crypto
import gleam/int
import gleam/string

/// Converts a single byte to hexadecimal
fn byte_to_hex(byte: Int) -> String {
  byte |> int.to_base16 |> string.pad_start(2, "0")
}

/// Converts binary hash to human-readable hexadecimal
fn hash_to_hex(bytes: BitArray) -> String {
  case bytes {
    <<byte:8, rest:bytes>> -> byte_to_hex(byte) <> hash_to_hex(rest)
    _ -> ""
  }
}

/// Creates an human-readable hexadecimal md5 hash
pub fn md5(utf8 data: String) -> String {
  hash_to_hex(
    crypto.new_hasher(crypto.Md5)
    |> crypto.hash_chunk(<<data:utf8>>)
    |> crypto.digest,
  )
}

//// Advent of Code 2026.
////
//// Each day is a module under `src/`, for example `src/day01.gleam`, with a
//// `main` function. Run one with `gleam run -m day01`.
////
//// Puzzle inputs live in `days/01/input.txt` (gitignored) and samples in
//// `days/01/sample.txt`.

import gleam/io
import gleam/string
import gleam/list
import gleam/int
import simplifile

pub fn main() -> Nil {
  io.println("Run a day with: gleam run -m day01")
}

/// Read `days/<day>/input.txt`. `day` is zero-padded, such as `"01"`.
pub fn input(day: String) -> String {
  read("days/" <> day <> "/input.txt")
}

/// Read `days/<day>/sample.txt`. `day` is zero-padded, such as `"01"`.
pub fn sample(day: String) -> String {
  read("days/" <> day <> "/sample.txt")
}

/// Split text into lines, dropping one trailing newline.
pub fn lines(text: String) -> List(String) {
  text
  |> string.trim_end
  |> string.split(on: "\n")
}

/// Read a file into a string. Panics if the file is missing or not UTF-8.
pub fn read(path: String) -> String {
  let assert Ok(contents) = simplifile.read(path)
  contents
}

pub fn show_ints(xs: List(Int)) -> String {
  xs |> list.map(int.to_string) |> string.join(", ") |> echo
}

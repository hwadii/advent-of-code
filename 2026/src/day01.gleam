import advent
import gleam/dict
import gleam/function
import gleam/int
import gleam/io
import gleam/list
import gleam/option.{None, Some}
import gleam/order
import gleam/pair
import gleam/result
import gleam/string

pub fn main() {
  let assert Ok(xs) =
    advent.input("01")
    |> advent.lines()
    |> list.map(int.parse)
    |> result.all
  list.group(xs, fn(x) { x })
  |> dict.to_list
  |> list.sort(fn(a, b) { int.compare(list.length(a.1), list.length(b.1)) })
  |> list.take(3)
  |> list.map(fn(x) { x.0 })
  |> list.fold(1, fn(acc, x) { acc * x })
  |> echo
}

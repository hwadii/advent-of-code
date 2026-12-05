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

const waypoints = [
  #("r", 0),
  #("o", 1),
  #("y", 2),
  #("g", 3),
  #("b", 4),
  #("v", 5),
]

pub fn main() {
  part2()
}

pub fn distance(xs: List(Int)) -> Int {
  list.window_by_2(xs)
  |> list.prepend(#(0, list.first(xs) |> result.unwrap(-1)))
  |> list.map(fn(s) {
    case int.compare(s.0, s.1) {
      order.Lt -> s.1 - s.0
      order.Eq -> 6
      order.Gt -> 6 + s.1 - s.0
    }
  })
  |> list.fold(0, int.add)
}

pub fn part1() {
  let ws = dict.from_list(waypoints)
  let assert Ok(sequence) =
    advent.sample("02")
    |> string.trim()
    |> string.to_graphemes()
    |> list.map(fn(c) { dict.get(ws, c) })
    |> result.all()
  echo distance(sequence)
}

pub fn rearrange(xs: List(Int)) -> List(Int) {
  list.sort(xs, order.reverse(int.compare))
}

pub fn part2() {
  let ws = dict.from_list(waypoints)
  let assert Ok(sequence) =
    advent.input("02")
    |> echo
    |> string.trim()
    |> string.to_graphemes()
    |> list.map(fn(c) { dict.get(ws, c) })
    |> result.all()
  rearrange(sequence)
  |> list.partition(fn(d) { d == 0 })
  |> fn(ps) {
    let #(left, right) = ps
    list.append(left, right)
  }
  |> distance |> echo
}

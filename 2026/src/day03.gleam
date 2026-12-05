import advent
import gleam/dict
import gleam/int
import gleam/list
import gleam/result
import gleam/string

pub fn main() {
  part1()
}

pub type Kind {
  Tree
  Ground
}

pub type Point =
  #(Int, Int)

pub type Grid =
  dict.Dict(Point, Kind)

pub fn grid_is_tree(grid: Grid, point: Point) -> Bool {
  case dict.get(grid, point) {
    Ok(k) -> k == Tree
    Error(Nil) -> False
  }
}

pub fn grid_is_square(grid: Grid, point: Point, target: Point) -> Bool {
  let d = target.0 - point.0
  dict.has_key(grid, point)
  && dict.has_key(grid, #(point.0, point.1 + d))
  && dict.has_key(grid, #(point.0 + d, point.1))
  && dict.has_key(grid, #(point.0 + d, point.1 + d))
}

pub fn grid_shoot_ray(
  grid: Grid,
  point: Point,
  max: Int,
  points: List(Point),
) -> List(Point) {
  case point {
    #(i, j) if i < max ->
      grid_shoot_ray(grid, #(i + 1, j), max, case dict.has_key(grid, #(i, j)) {
        True -> list.append(points, [#(i, j)])
        False -> points
      })
    _ -> points
  }
}

pub fn part1() {
  let parsed =
    advent.input("03")
    |> advent.lines()
    |> list.map(string.to_graphemes)
  let assert Ok(width) =
    list.first(parsed) |> result.map(fn(row) { list.length(row) })
  let grid =
    list.index_map(parsed, fn(row, i) {
      list.index_map(row, fn(k, j) {
        case k {
          "#" -> #(#(j, i), Tree)
          "." -> #(#(j, i), Ground)
          _ -> panic as "unreachable"
        }
      })
    })
    |> list.flatten()
    |> list.filter(fn(x) {
      let #(_, k) = x
      k == Tree
    })
    |> dict.from_list()
  dict.keys(grid)
  |> list.map(fn(point) {
    grid_shoot_ray(grid, point, width, [])
    |> list.drop(1)
    |> list.map(fn(target) { grid_is_square(grid, point, target) })
    |> list.count(fn(s) { s })
  })
  |> list.fold(0, int.add)
  |> echo
}

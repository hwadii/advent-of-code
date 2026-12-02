import advent
import gleeunit

pub fn main() -> Nil {
  gleeunit.main()
}

pub fn lines_test() {
  assert advent.lines("one\ntwo\n") == ["one", "two"]
}

pub fn read_test() {
  assert advent.read("test/fixture.txt") |> advent.lines == ["one", "two"]
}

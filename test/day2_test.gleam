import day2.{move, run_easy, run_hard}
import gleam/string

pub fn easy_test() -> Nil {
  assert 16 == run_easy("obbvb")
  assert 11 == run_easy("roygbv")
  assert 30 == run_easy("vbgyor")
  assert 35 == run_easy("vvvvvv")
}

pub fn hard_test() -> Nil {
  assert 32 == run_hard("rybryb")
  assert 33 == run_hard("vrvbvg")
  assert 55 == run_hard("groovyyoyo")
  assert 103 == run_hard("roygbvroygbvroygbv")
}

pub fn move_test() -> Nil {
  let state = day2.State(segment: day2.Roygbv, steps_taken: 0)
  let assert [r, o, y, g, b, v] = string.to_utf_codepoints("roygbv")

  assert move(r, state).steps_taken == 6
  assert move(o, state).steps_taken == 1
  assert move(y, state).steps_taken == 2
  assert move(g, state).steps_taken == 3
  assert move(b, state).steps_taken == 4
  assert move(v, state).steps_taken == 5
}

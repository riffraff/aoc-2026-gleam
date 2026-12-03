import gleam/int
import gleam/list
import gleam/string

pub fn parse(input: String) -> List(UtfCodepoint) {
  string.to_utf_codepoints(input)
}

fn run_helper(program: List(UtfCodepoint), state: State) -> State {
  case program {
    [] -> state
    [head, ..rest] -> {
      let new_state = move(head, state)
      run_helper(rest, new_state)
    }
  }
}

pub fn run_easy(input: String) -> Int {
  let program = string.to_utf_codepoints(input)
  let state = State(segment: Roygbv, steps_taken: 0)
  let final_state = run_helper(program, state)
  final_state.steps_taken
}

pub fn run_hard(input: String) -> Int {
  let program = string.to_utf_codepoints(input)
  let colors = string.to_utf_codepoints("roygbv")
  let ordered_program =
    list.sort(program, fn(a, b) {
      int.compare(ordering_index(a, colors), ordering_index(b, colors))
    })
  let state = State(segment: Roygbv, steps_taken: 0)
  let final_state = run_helper(ordered_program, state)
  final_state.steps_taken
}

fn ordering_index(needle: UtfCodepoint, colors: List(UtfCodepoint)) -> Int {
  case color_index(needle, colors, 0) {
    0 -> 0
    index -> 6 - index
  }
}

fn color_index(
  needle: UtfCodepoint,
  colors: List(UtfCodepoint),
  index: Int,
) -> Int {
  case colors {
    [] -> panic as "Program contains a character outside roygbv"
    [head, ..rest] ->
      case head == needle {
        True -> index
        False -> color_index(needle, rest, index + 1)
      }
  }
}

pub type Segment {
  Roygbv
  Oygbvr
  Ygbvro
  Gbvroy
  Bvrogy
  Vrogyb
}

fn rotate(state: Segment) -> Segment {
  case state {
    Roygbv -> Oygbvr
    Oygbvr -> Ygbvro
    Ygbvro -> Gbvroy
    Gbvroy -> Bvrogy
    Bvrogy -> Vrogyb
    Vrogyb -> Roygbv
  }
}

pub type State {
  State(segment: Segment, steps_taken: Int)
}

fn next_waypoint(segment: Segment) -> UtfCodepoint {
  let cp = fn(char: String) -> UtfCodepoint {
    let assert [codepoint] = string.to_utf_codepoints(char)
    codepoint
  }
  case segment {
    Roygbv -> cp("o")
    Oygbvr -> cp("y")
    Ygbvro -> cp("g")
    Gbvroy -> cp("b")
    Bvrogy -> cp("v")
    Vrogyb -> cp("r")
  }
}

/// assumes that the needle is in the list
pub fn move(needle: UtfCodepoint, state: State) -> State {
  let State(segment, steps_taken) = state

  case next_waypoint(segment) {
    next if next == needle -> State(rotate(segment), steps_taken + 1)
    _ -> move(needle, State(rotate(segment), steps_taken + 1))
  }
}

import gleam/string

pub fn parse(input: String) -> List(UtfCodepoint) {
  string.to_utf_codepoints(input)
}

fn run_helper(program: List(UtfCodepoint), state: State) -> State {
  case program {
    [] -> state
    [head, ..rest] -> {
      echo "head"
      echo string.from_utf_codepoints([head])
      echo "state"
      echo state
      let new_state = move(head, state)
      echo "new state"
      echo new_state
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

pub fn run_hard(_input: String) -> Int {
  1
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
  State(
    segment: Segment,
    steps_taken: Int
  )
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


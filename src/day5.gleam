import gleam/int
import gleam/list
import gleam/set.{type Set}
import gleam/string
import gleam/result


pub type Op {
  Octal
  Backspace
  Divide(Int)
  Multiply(Int)
  Append(Int)
  Replace(Int, Int)
}

fn parse_int(s: String) -> Int {
  case int.parse(s) {
    Ok(i) -> i
    Error(_) -> {
      panic as { "Invalid integer: '" <> s <> "'" }
    }
  }
}

pub fn parse(input: String) -> List(Op) {
  let ops = string.split(string.trim(input), " ")
  let parse_op = fn(str) {
    let op = string.drop_start(str, 1) |> string.drop_end(1)
    case op {
      "oct" -> Octal
      "bksp" -> Backspace
      "/" <> num -> Divide(parse_int(num))
      "*" <> num -> Multiply(parse_int(num))
      _ ->
        case string.split(op, "->") {
          [a, b] -> Replace(parse_int(a), parse_int(b))
          _ -> Append(parse_int(op))
        }
    }
  }
  list.map(ops, parse_op)
}

pub fn replace_digit(digit: Int, a: Int, b: Int) -> Int {
  case digit {
    _ if digit == a -> b
    _ -> digit
  }
}

pub fn to_digits(int: Int) -> List(Int) {
  let str = int.to_string(int)
  let chars = string.split(str, "")
  list.map(chars, parse_int)
}

pub fn from_digits(digits: List(Int)) -> Int {
  let str = list.map(digits, int.to_string) |> string.join("")
  parse_int(str)
}

pub fn run_op(op: Op, display: List(Int)) -> List(Int) {
  case op {
    Append(n) if display == [0] -> [n]
    Append(n) -> list.append(display, [n])
    Backspace -> {
      let disp = list.take(display, list.length(display) - 1)
      case disp {
        [] -> [0]
        _ -> disp
      }
    }
    Divide(n) -> {
      from_digits(display) |> fn(value) { value / n } |> to_digits
    }
    Multiply(n) -> {
      from_digits(display) |> fn(value) { value * n } |> to_digits
    }
    Replace(a, b) -> list.map(display, replace_digit(_, a, b))
    Octal -> {
      from_digits(display)
      |> fn(value) { int.to_base_string(value, 8) }
      |> result.unwrap("Invalid octal conversion")
      |> fn(str) { string.split(str, "") }
      |> list.map(parse_int)
    }
  }
}

pub fn process(ops: List(Op), display: List(Int)) -> List(Int) {
  case ops {
    [] -> display
    [op, ..rest] -> {
      process(rest, run_op(op, display))
    }
  }
}

pub fn all_permutations(
  items: List(anything),
  max: Int,
) -> List(List(anything)) {
  case max {
    1 -> list.map(items, fn(item) { [item] })
    _ -> {
      let perms = all_permutations(items, max - 1)
      let new_perms: List(List(List(anything))) =
        list.map(items, fn(item) {
          list.map(perms, fn(p) { list.append(p, [item]) })
        })
      let mergeable: List(List(anything)) = list.flatten(new_perms)
      list.append(perms, mergeable)
    }
  }
}

pub fn op_to_string(op: Op) -> String {
  case op {
    Octal -> "[oct]"
    Backspace -> "[bksp]"
    Divide(n) -> "[/" <> int.to_string(n) <> "]"
    Multiply(n) -> "[*" <> int.to_string(n) <> "]"
    Append(n) -> "[" <> int.to_string(n) <> "]"
    Replace(a, b) -> "[" <> int.to_string(a) <> "->" <> int.to_string(b) <> "]"
  }
}

pub fn run_easy(input: String) -> Int {
  let ops = parse(input)
  let sequences = all_permutations(ops, 3)
  sequences
  |> list.unique()
  |> list.map(fn(seq) {
    let result = process(seq, [0])
    let int_strings = list.map(result, int.to_string)
    parse_int(string.join(int_strings, ""))
  })
  |> list.unique()
  |> int.sum()
}

pub fn run_hard_helper(
  results: List(List(Int)),
  ops: List(Op),
) -> List(List(Int)) {
  let new_results =
    list.flat_map(results, fn(digits) {
      list.map(ops, fn(op) { run_op(op, digits) })
    })
  let merged =
    list.append(results, new_results)
    |> list.unique()
    |> list.filter(fn(digits) { list.length(digits) <= 4 })
  case list.length(merged) == list.length(results) {
    True -> merged
    False -> run_hard_helper(merged, ops)
  }
}

pub fn run_hard(input: String) -> Int {
  let ops = parse(input)
  let results = run_hard_helper([[0]], ops)
  list.map(results, fn(digits) {
    let int_strings = list.map(digits, int.to_string)
    parse_int(string.join(int_strings, ""))
  })
  |> int.sum()
}

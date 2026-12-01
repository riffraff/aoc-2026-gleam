import gleam/dict.{type Dict}
import gleam/int
import gleam/list
import gleam/option.{None, Some}
import gleam/order.{type Order}
import gleam/string

fn tally(ints: List(Int)) -> Dict(Int, Int) {
  let inc = fn(x) {
    case x {
      Some(i) -> i + 1
      None -> 0
    }
  }
  let update = fn(counts, el) { dict.upsert(counts, el, inc) }
  list.fold(ints, dict.new(), update)
}

fn parse(input: String) -> List(Int) {
  let lines = string.split(input, on: "\n")
  list.filter_map(lines, int.parse)
}

fn run(input: String, compare: fn(#(Int, Int), #(Int, Int)) -> Order) -> Int {
  parse(input)
  |> tally
  |> dict.to_list
  |> list.sort(compare)
  |> list.take(3)
  |> list.map(fn(pair) { pair.0 })
  |> list.fold(1, fn(a, b) { a * b })
}

pub fn run_easy(input: String) -> Int {
  run(input, fn(a, b) { int.compare(b.1, a.1) })
}

pub fn run_hard(input: String) -> Int {
  run(input, fn(a, b) { int.compare(a.1, b.1) })
}

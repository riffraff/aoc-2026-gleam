import argv
import day1
import day2
import day5
import gleam/int
import simplifile

pub fn parse(day: Int) -> String {
  let assert Ok(text) = simplifile.read("inputs/" <> int.to_string(day))
  text
}

fn puts(whatevs: typ) -> Nil {
  echo whatevs
  Nil
}

pub fn main() -> Nil {
  let assert [_name, day] = argv.load().arguments
  let assert Ok(input) = simplifile.read(from: "inputs/" <> day <> ".input")
  case day {
    "1" -> {
      puts(day1.run_easy(input))
      puts(day1.run_hard(input))
    }
    "2" -> {
      puts(day2.run_easy(input))
      puts(day2.run_hard(input))
    }
    "5" -> {
      puts(day5.run_easy(input))
      puts(day5.run_hard(input))
    }
    _ -> {
      puts("plz provide day")
    }
  }
  Nil
}
